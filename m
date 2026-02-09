From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Mon, 09 Feb 2026 20:03:26 +0000
Message-ID: <481927.rc2784267900@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2784267900
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
> @@ -0,0 +1,78 @@
> [...]
> +  stdenv,
> +  nodejs,
> +  npmHooks,
> +  fetchpatch2,
> +  fetchNpmDeps,
> +  fetchzip,
> +  fetchFromGitHub,
> +  tailwindcss_4,

```suggestion
  stdenv,
  fetchpatch2,
  fetchNpmDeps,
  fetchzip,
  fetchFromGitHub,
  npmHooks,
    
  tailwindcss_4,
  nodejs,
```
