From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 04:21:12 +0000
Message-ID: <445238.rc2450388256@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc2450103642@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc2450103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450388256
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +{
> +  options = {
> +    services.wanderer = {
> +      enable = mkEnableOption "wanderer";
> +
> +      origin = mkOption {
> +        type = types.str;
> +        default = "https://pathfinder.paki.place";

Ah crap sorry, left in the value from my personal module. Fixed.
