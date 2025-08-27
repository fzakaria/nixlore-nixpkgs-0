From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Wed, 27 Aug 2025 17:25:48 +0000
Message-ID: <437493.rc2304784370@nixpkgs.nixlore.dev>
In-Reply-To: <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2304784370
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,

> It is highly recommended to use a pinned version of pnpm (i.e. pnpm_8 or pnpm_9), to increase future reproducibility. It might also be required to use an older version, if the package needs support for a certain lock file version.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pnpm-javascript-pnpm
```suggestion
  pnpm_9,
```
is what upstream uses
