From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Sun, 26 Jul 2026 09:10:18 +0000
Message-ID: <536963.rc3652158895@nixpkgs.nixlore.dev>
In-Reply-To: <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3652158895
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix

@grandjeanlab I'll be honest with you, I'm a bit hesitant with this PR - not sure it fits into Nixpkgs Python packages collections. It wasn't update since 1.5 years ago, and it barely consists of anything that cannot be copy pasted to a project - it simply consists of [this file](https://github.com/BlakeRMills/MetBrewer/blob/main/Python/met_brewer/palettes.py) which has only 3 functions, and in general it is not designed that well if you ask me :)
