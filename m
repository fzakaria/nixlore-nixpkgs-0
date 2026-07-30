From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Thu, 30 Jul 2026 00:45:28 +0000
Message-ID: <531390.rc3679051958@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3679051958
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  cfg = config.programs.entropy;
> +  inherit (lib) mkEnableOption mkIf;
> +in
> +{
> +  options.programs.entropy = {
> +    enable = mkEnableOption "Entropy keyboard configurator";

Please expand on this option description with something like this: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/hackrf.nix#L18-L20
