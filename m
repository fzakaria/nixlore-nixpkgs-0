From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend2: init at 2.0.5
Date: Fri, 02 Oct 2026 15:58:23 +0000
Message-ID: <564391.rc4167455067@nixpkgs.nixlore.dev>
In-Reply-To: <564391.patch.78e038eaaa05@nixpkgs.nixlore.dev>
References: <564391@nixpkgs.nixlore.dev> <564391.patch.78e038eaaa05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564391#discussion_r4167455067
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend2/package.nix b/pkgs/by-name/be/bend2/package.nix
> @@ -0,0 +1,108 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  bun,
> +  llvmPackages,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
