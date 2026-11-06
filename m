From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Fri, 06 Nov 2026 07:50:48 +0000
Message-ID: <583240.rc4490199782@nixpkgs.nixlore.dev>
In-Reply-To: <583240.patch.fc119d6a2669@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev> <583240.patch.fc119d6a2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#discussion_r4490199782
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/windtrap/ppx.nix b/pkgs/development/ocaml-modules/windtrap/ppx.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ppxlib,
> +}:
> +
> +buildDunePackage {
> +  pname = "ppx_windtrap";
> +  inherit (windtrap) version src;
> +
> +  minimalOCamlVersion = "5.0";

```suggestion
  minimalOCamlVersion = "5.3";
```
