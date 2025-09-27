From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 17:43:19 +0000
Message-ID: <446307.rc2384259422@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384103535@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384103535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384259422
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

Oh nice, I didn't knew about that one.
