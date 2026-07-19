From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.falcon: refactor
Date: Sun, 19 Jul 2026 20:07:36 +0000
Message-ID: <543185.rc3611271041@nixpkgs.nixlore.dev>
In-Reply-To: <543185.patch.2124090ada11@nixpkgs.nixlore.dev>
References: <543185@nixpkgs.nixlore.dev> <543185.patch.2124090ada11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543185#discussion_r3611271041
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix

And looks like orjson needs to be guarded for 3.15, too.

https://github.com/falconry/falcon/blob/e18c27f454b58041c9a48e921f75182aa204d8a9/requirements/tests#L24
