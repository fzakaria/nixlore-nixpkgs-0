From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Thu, 25 Jun 2026 09:50:22 +0000
Message-ID: <526624.rc3473438872@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3473438872
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  cfg = config.services.oo7;
> +in
> +{
> +  options = {
> +    services.oo7 = {
> +      enable = lib.mkEnableOption ''
> +        Whether to enable oo7, a service providing the Secret Service D-Bus API.

This will have the "Wether to enable" part added by mkEnableOption automatically.

```suggestion
        oo7, a service providing the Secret Service D-Bus API.
```
