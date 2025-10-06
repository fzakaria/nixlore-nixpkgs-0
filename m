From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.synchronizer: init at 0.1
Date: Mon, 06 Oct 2025 01:54:09 +0000
Message-ID: <448246.rc2404794568@nixpkgs.nixlore.dev>
In-Reply-To: <448246.patch.6c3c3951fb76@nixpkgs.nixlore.dev>
References: <448246@nixpkgs.nixlore.dev> <448246.patch.6c3c3951fb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448246#discussion_r2404794568
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/synchronizer/default.nix b/pkgs/development/ocaml-modules/synchronizer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  prelude,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "synchronizer";
> +  version = "0.1";
> +
> +  minimalOCamlVersion = "4.14";

```suggestion
  minimalOCamlVersion = "5.1";
```
