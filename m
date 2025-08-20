From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at 0-unstable-2025-08-13
Date: Wed, 20 Aug 2025 01:14:04 +0000
Message-ID: <434858.rc2286743692@nixpkgs.nixlore.dev>
In-Reply-To: <434858.patch.4c75542c6441@nixpkgs.nixlore.dev>
References: <434858@nixpkgs.nixlore.dev> <434858.patch.4c75542c6441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434858#discussion_r2286743692
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  go,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "gow";
> +  version = "unstable-2025-08-13";

[Versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
```suggestion
  version = "0-unstable-2025-08-13";
```
