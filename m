From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 16:24:00 +0000
Message-ID: <446307.rc2386184034@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384103535@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384103535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386184034
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
> [...]
> +
> +    settings = lib.mkOption {
> +      description = ''
> +        Config options for the main config file.
> +      '';
> +      type = lib.types.submodule {
> +        options = {
> +          general = lib.mkOption {

Alright, I tried to change that into a freeform.
