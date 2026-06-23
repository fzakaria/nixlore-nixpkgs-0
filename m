From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Tue, 23 Jun 2026 07:16:20 +0000
Message-ID: <526624.rc3457759502@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3457759502
X-GitHub-Login: DaRacci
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

This doesn't read to well as an `mkEnableOption`, it would have the description of "Whether to enable Service providing the Secret Service D-Bus API.".

See how the gnome keyrings description is written:
"Whether to enable GNOME Keyring daemon, a service designed to take care of the user’s security credentials, such as user names and passwords."
