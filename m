From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Sun, 31 May 2026 07:02:36 +0000
Message-ID: <513785.rc3329839329@nixpkgs.nixlore.dev>
In-Reply-To: <513785.rc3230542000@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.rc3230542000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3329839329
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -148,6 +148,20 @@ in
>          '';
>        };
>  
> +      vault = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.attrsOf lib.types.path);

Done.
