From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 22:38:13 +0000
Message-ID: <532071.rc3591218379@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3591117017@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3591117017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3591218379
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +68,37 @@ in
>          '';
>        };
>      };
> +    secrets = mkOption {
> +      type = types.submodule {
> +        options = {
> +          HBOX_AUTH_API_KEY_PEPPER = mkOption {

That’s where my head was at. Happy to simplify it but this felt more explicit and obvious for users.
