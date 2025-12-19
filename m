From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 09:00:23 +0000
Message-ID: <471693.rc2634265599@nixpkgs.nixlore.dev>
In-Reply-To: <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2634265599
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix

If this is a library, it shouldn't be defined in `pkgs/by-name`. See [python documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications).
