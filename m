From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 04:47:11 +0000
Message-ID: <469177.rc2601079680@nixpkgs.nixlore.dev>
In-Reply-To: <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev> <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#discussion_r2601079680
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
> @@ -4,32 +4,32 @@
> [...]
>    pname = "prometheus";
> -  version = "1.2";
> +  version = "1.3";
>  
>    src = fetchurl {
>      url = "https://github.com/mirage/prometheus/releases/download/v${version}/prometheus-${version}.tbz";
> -    sha256 = "sha256-g2Q6ApprbecdFANO7i6U/v8dCHVcSkHVg9wVMKtVW8s=";
> +    sha256 = "sha256-4C0UzwaCgqtk5SGIY89rg0dxdrKm63lhdcOaQAa20L8=";

```suggestion
    hash = "sha256-4C0UzwaCgqtk5SGIY89rg0dxdrKm63lhdcOaQAa20L8=";
```
