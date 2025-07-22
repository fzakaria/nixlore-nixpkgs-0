From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add melange-json-native 2.0.0
Date: Tue, 22 Jul 2025 16:54:59 +0000
Message-ID: <427482.rc2223234404@nixpkgs.nixlore.dev>
In-Reply-To: <427482.patch.e8c990c4ca62@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev> <427482.patch.e8c990c4ca62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482#discussion_r2223234404
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/native.nix b/pkgs/development/ocaml-modules/melange-json/native.nix
> @@ -0,0 +1,19 @@
> [...]
> +  ppxlib,
> +  yojson,
> +}:
> +
> +buildDunePackage {
> +  pname = "melange-json-native";
> +  inherit (melange-json) version src;
> +  propagatedBuildInputs = [

```suggestion
  minimalOCamlVersion = "4.12";
  propagatedBuildInputs = [
```
