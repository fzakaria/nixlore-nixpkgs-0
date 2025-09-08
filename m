From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/nixos: move number typed port options to types.port
Date: Mon, 08 Sep 2025 13:25:45 +0000
Message-ID: <441136.rc2330246553@nixpkgs.nixlore.dev>
In-Reply-To: <441136.rc2330239348@nixpkgs.nixlore.dev>
References: <441136@nixpkgs.nixlore.dev> <441136.rc2330239348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441136#discussion_r2330246553
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/icingaweb2/module-monitoring.nix b/nixos/modules/services/web-apps/icingaweb2/module-monitoring.nix
> @@ -158,7 +158,7 @@ in
>                };
>  
>                port = mkOption {
> -                type = nullOr str;
> +                type = nullOr port;

Yeah the string will definitely cause an issue, I am removing those
