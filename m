From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 04:11:44 +0000
Message-ID: <494397.rc3252017657@nixpkgs.nixlore.dev>
In-Reply-To: <494397.patch.99c1c4b80854@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev> <494397.patch.99c1c4b80854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#discussion_r3252017657
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
> @@ -2,27 +2,51 @@
>    lib,
>    buildNpmPackage,
>    fetchFromGitHub,
> +
> +  nix-update-script,
>  }:
>  
>  buildNpmPackage rec {

```suggestion
buildNpmPackage (finalAttrs: {
```
