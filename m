From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Fri, 26 Jun 2026 18:14:09 +0000
Message-ID: <518860.rc3483301336@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3404463957@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3404463957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3483301336
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -68,6 +68,7 @@ let
>      ];
>      extraRootSpecialArgs = {
>        systemdPackage = config.systemd.package;
> +      inherit pkgs;

thanks, i made `pkgs` throw as we had before now
