From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-crontab: modernize
Date: Tue, 18 Aug 2026 16:30:22 +0000
Message-ID: <548699.rc3806016356@nixpkgs.nixlore.dev>
In-Reply-To: <548699.rc3702861745@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev> <548699.rc3702861745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699#discussion_r3806016356
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3695,8 +3693,6 @@ self: super: with self; {
>  
>    cronsim = callPackage ../development/python-modules/cronsim { };

Im sorry i dont understand what you mean, the [now removed package](https://github.com/fabaff/nixpkgs/blob/1681e76bd69a4fd0be27552e93b1abdec67392d5/pkgs/development/python-modules/crontab/default.nix#L16-L21) has the same source as the [new one](https://github.com/fabaff/nixpkgs/blob/crontab-fix/pkgs/development/python-modules/python-crontab/default.nix#L17-L22)

[parse-crontab](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/parse-crontab/default.nix) is entirely unrelated
