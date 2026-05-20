From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.9.1 -> 6.0.2
Date: Wed, 20 May 2026 22:21:39 +0000
Message-ID: <522198.rc3277530098@nixpkgs.nixlore.dev>
In-Reply-To: <522198.patch.11518ef82bf5@nixpkgs.nixlore.dev>
References: <522198@nixpkgs.nixlore.dev> <522198.patch.11518ef82bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522198#discussion_r3277530098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -30,14 +30,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "xrootd";
> -  version = "5.9.1";
> +  version = "6.0.2";

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Let's enable those while we're at it.
(could do in a follow-up PR actually)
