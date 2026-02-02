From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 02 Feb 2026 17:38:12 +0000
Message-ID: <434560.rc2755508061@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.ea3e190c7ef0@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.ea3e190c7ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2755508061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
> @@ -0,0 +1,21 @@
> [...]
> +  inherit (config.boot.kernelPackages) hid-fanatecff;
> +  inherit (lib) maintainers mkEnableOption mkIf;
> +in
> +{
> +  options.hardware.hid-fanatecff = {
> +    enable = mkEnableOption ''
> +      a Linux kernel driver that aims to add support for Fanatec devices
> +    '';

```suggestion
    enable = mkEnableOption "hid-fanatecff, a Linux kernel driver that aims to add support for Fanatec devices";
```
