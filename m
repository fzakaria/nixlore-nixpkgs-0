From: "DisguisedPigeon" <DisguisedPigeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix swap creation failure
Date: Sun, 02 Nov 2025 17:13:30 +0000
Message-ID: <457346.rc2484913922@nixpkgs.nixlore.dev>
In-Reply-To: <457346.rc2482830733@nixpkgs.nixlore.dev>
References: <457346@nixpkgs.nixlore.dev> <457346.rc2482830733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457346#discussion_r2484913922
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -292,12 +292,13 @@ in
>              ++ lib.optional sw.randomEncryption.enable pkgs.cryptsetup;
>  
>              environment.DEVICE = sw.device;
> +            enableStrictShellChecks = true;

Ready!
