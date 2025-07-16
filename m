From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Wed, 16 Jul 2025 16:20:02 +0000
Message-ID: <425819.rc2210899080@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2210899080
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    hash = "sha256-fNTDNGnVgmZ+Ys05IcH6vX3RcBzASgawWBvtZicAPMU=";
> +  };
> +
> +  cargoHash = "sha256-Cyh8VPUOxAV8EblSXeuYCx5bVTfwZnWh8NxqlcQoiFI=";
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${pname}-${version}-npm-deps";
> +    src = src;

```suggestion
    inherit (finalAttrs) src;
```
