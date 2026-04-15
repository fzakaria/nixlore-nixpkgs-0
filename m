From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:28:43 +0000
Message-ID: <504271.rc3086414378@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086414378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  pname = "igf";
> +  version = "1.1.2";
> +
> +  nodejs = nodejs_22;
> +
> +  # The npm release ships the built CLI and web assets that are absent from the Git tag.
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/${finalAttrs.pname}/-/${finalAttrs.pname}-${finalAttrs.version}.tgz";

```suggestion
    url = "https://registry.npmjs.org/igf/-/igf-${finalAttrs.version}.tgz";
```
