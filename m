From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 22 Jul 2026 05:02:07 +0000
Message-ID: <544393.rc3627588979@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3627588979
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,161 @@
> [...]
> +    networking.firewall.interfaces = lib.genAttrs cfg.firewallInterfaces (_: {
> +      allowedTCPPorts = [
> +        47984
> +        47989
> +        48010
> +      ];
> +      allowedUDPPorts = [
> +        47998

```suggestion
        5353
        47998
```
