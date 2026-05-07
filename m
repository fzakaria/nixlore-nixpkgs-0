From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Thu, 07 May 2026 00:34:56 +0000
Message-ID: <438722.rc3198307936@nixpkgs.nixlore.dev>
In-Reply-To: <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r3198307936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
> @@ -0,0 +1,73 @@
> [...]
> +in
> +{
> +  options.services.stash-clipboard = {
> +    enable = mkEnableOption "stash, a Wayland clipboard manager";
> +
> +    package = mkPackageOption pkgs [ "stash-clipboard" ] { };
> +
> +    flags = mkOption {

Normally we call those arguments
