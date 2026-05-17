From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayimg: 4.7 -> 5.2
Date: Sun, 17 May 2026 12:45:05 +0000
Message-ID: <502408.rc3254648659@nixpkgs.nixlore.dev>
In-Reply-To: <502408.patch.691ddc98741b@nixpkgs.nixlore.dev>
References: <502408@nixpkgs.nixlore.dev> <502408.patch.691ddc98741b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502408#discussion_r3254648659
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix

Please remove `libexif` as it's been replaced by `exiv2`.
