From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: enable strictDeps, __structuredAttrs
Date: Thu, 27 Aug 2026 03:46:22 +0000
Message-ID: <555839.rc3868549244@nixpkgs.nixlore.dev>
In-Reply-To: <555839.rc3865384442@nixpkgs.nixlore.dev>
References: <555839@nixpkgs.nixlore.dev> <555839.rc3865384442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555839#discussion_r3868549244
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
> @@ -1,7 +1,7 @@
>  {
>    name = "adguardhome";
>  
> -  nodes = {
> +  containers = {
>      nullConf = {
>        services.adguardhome.enable = true;
>      };

oops
