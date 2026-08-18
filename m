From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-crontab: modernize
Date: Tue, 18 Aug 2026 16:34:09 +0000
Message-ID: <548699.rc3806041744@nixpkgs.nixlore.dev>
In-Reply-To: <548699.rc3702861745@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev> <548699.rc3702861745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699#discussion_r3806041744
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3695,8 +3693,6 @@ self: super: with self; {
>  
>    cronsim = callPackage ../development/python-modules/cronsim { };

Also i feel like i didnt communicate clearly what i meant in my initial comment, i meant a throw + warning message in `pkgs/top-level/python-aliases.nix`. That file is used for both aliases and warnings
