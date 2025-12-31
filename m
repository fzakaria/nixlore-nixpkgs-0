From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bincrypter: init at v1.3
Date: Wed, 31 Dec 2025 00:24:09 +0000
Message-ID: <471222.rc2654350257@nixpkgs.nixlore.dev>
In-Reply-To: <471222.patch.c075ed4e7d61@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev> <471222.patch.c075ed4e7d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222#discussion_r2654350257
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  pkgs,
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
