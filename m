From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_top-level.nix:_recurse_into_`rPackages`_and_`em?= =?utf-8?q?acsPackages`_during_re=E2=80=A6?=
Date: Sun, 15 Nov 2026 10:22:41 +0000
Message-ID: <588528.rc4577983966@nixpkgs.nixlore.dev>
In-Reply-To: <588528.patch.18aea881368a@nixpkgs.nixlore.dev>
References: <588528@nixpkgs.nixlore.dev> <588528.patch.18aea881368a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588528#discussion_r4577983966
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7959,7 +7958,6 @@ with pkgs;
>    # We want emacsPackages to be visible in search but not be build on hydra
>    emacsPackages = recurseIntoAttrsWith {
>      hydra = false;

This line makes sure that they don't get evaled by hydra
