From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 19:38:12 +0000
Message-ID: <446307.rc2384292955@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384095660@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384095660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384292955
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
>        defaultText = lib.literalExpression "config.networking.hostName";
>      };
>  
> -    localConfig = lib.mkOption {
> +    hub = lib.mkOption {

It does not seem to bring anything more than adding a description to it. I'm fine with either keeping them or removing them.
