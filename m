From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: enable strictDeps, __structuredAttrs
Date: Wed, 26 Aug 2026 17:59:00 +0000
Message-ID: <555839.rc3865384442@nixpkgs.nixlore.dev>
In-Reply-To: <555839@nixpkgs.nixlore.dev>
References: <555839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555839#discussion_r3865384442
X-GitHub-Login: Sigmanificient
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

leftover?
