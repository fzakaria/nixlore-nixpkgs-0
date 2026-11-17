From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.thumper:_init_at_0.1.0;_ocamlPack?= =?utf-8?q?ages.windtrap:_0.1.0_=E2=86=92_0.3.1;_ocamlPackages.ppx=5Fwindt?= =?utf-8?q?rap:_patch;_ocamlPackages.{matrix,mosaic,toffee}:_0.1.0_?= =?utf-8?q?=E2=86=92_0.2.0;_ocamlPackages.k7:_0.9.0_=E2=86=92_0.10.0;_ocam?= =?utf-8?q?lPackages.console:_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 17 Nov 2026 13:32:31 +0000
Message-ID: <586157.rc4600268013@nixpkgs.nixlore.dev>
In-Reply-To: <586157.patch.40aaecc7e659@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev> <586157.patch.40aaecc7e659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157#discussion_r4600268013
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/windtrap/default.nix b/pkgs/development/ocaml-modules/windtrap/default.nix
> @@ -4,14 +4,14 @@
> [...]
>  }:
>  
> -buildDunePackage {
> +buildDunePackage (finalAttrs: {
>    pname = "windtrap";
> -  version = "0.1.0";
> +  version = "0.3.1";
>    minimalOCamlVersion = "5.0";

```suggestion
  minimalOCamlVersion = "5.2";
```
Windtrap 0.3.1 won’t build with OCaml < 5.2.
