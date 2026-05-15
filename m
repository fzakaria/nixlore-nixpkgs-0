From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.35 -> 0.0.36
Date: Fri, 15 May 2026 12:34:07 +0000
Message-ID: <520417.rc3248194517@nixpkgs.nixlore.dev>
In-Reply-To: <520417.patch.c0518a99e56e@nixpkgs.nixlore.dev>
References: <520417@nixpkgs.nixlore.dev> <520417.patch.c0518a99e56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520417#discussion_r3248194517
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -17,14 +17,14 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ty";
> -  version = "0.0.35";
> +  version = "0.0.36";

```suggestion
  version = "0.0.36";
  __structuredAttrs = true;
```
While we're at it.
