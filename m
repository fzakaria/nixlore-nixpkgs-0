From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_top-level.nix:_recurse_into_`rPackages`_and_`em?= =?utf-8?q?acsPackages`_during_re=E2=80=A6?=
Date: Sun, 15 Nov 2026 10:18:29 +0000
Message-ID: <588528.rc4577972070@nixpkgs.nixlore.dev>
In-Reply-To: <588528.rc4577942048@nixpkgs.nixlore.dev>
References: <588528@nixpkgs.nixlore.dev> <588528.rc4577942048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588528#discussion_r4577972070
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7959,7 +7958,6 @@ with pkgs;
>    # We want emacsPackages to be visible in search but not be build on hydra

Yes, none of those get build by hydra with this change, this just makes it so that they can be searched via `nix-env` and `nix search`, but there seems to be an issue with CI which makes it think that those are now getting build on hydra even though they would not.
