From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Wed, 24 Jun 2026 13:23:34 +0000
Message-ID: <526624.rc3467410713@nixpkgs.nixlore.dev>
In-Reply-To: <526624.rc3457759502@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.rc3457759502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3467410713
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cfg = config.services.oo7;
> +in
> +{
> +  options = {
> +    services.oo7 = {
> +      enable = lib.mkEnableOption ''
> +        Service providing the Secret Service D-Bus API.
> +      '';

Thanks for the review! I appreciate it so much. Just updated the description to be worded a bit nicer
