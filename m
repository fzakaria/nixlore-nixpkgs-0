From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Sun, 22 Mar 2026 11:47:58 +0000
Message-ID: <501182.rc2971427284@nixpkgs.nixlore.dev>
In-Reply-To: <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev> <501182.patch.e9d4ea743611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#discussion_r2971427284
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +ocaml-ng.ocamlPackages_4_14.buildDunePackage {
> +  pname = "malfunction";
> +  defaultVersion = "0.7.1";
> +  version = "0.7.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/stedolan/malfunction/archive/refs/tags/v0.7.1.tar.gz";

```suggestion
    url = "https://github.com/stedolan/malfunction/archive/refs/tags/v${finalAttrs.version}.tar.gz";
```
