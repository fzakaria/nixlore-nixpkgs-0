From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:23:54 +0000
Message-ID: <454768.rc2455892455@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455892455
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
> @@ -0,0 +1,84 @@
> [...]
> +  cfg = config.hardware.antec;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.kruziikrel13 ];
> +
> +  options = {
> +    hardware.antec = {
> +      enable = mkEnableOption "Enable support for Antec Flux Pro GPU and CPU Temperature Sensor.";

`mkEnableOption` formats the message as `Whether to enable ${msg}.`, making this end up as `Whether to enable Enable support [...] Temperature Sensor..`
