From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 19:40:12 +0000
Message-ID: <446307.rc2384293847@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384095660@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384095660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384293847
X-GitHub-Login: TornaxO7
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

I'd keep it then. Adding a (little helpful) description is better than no helpful description at all.
