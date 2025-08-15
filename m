From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 01:41:31 +0000
Message-ID: <433774.rc2278059643@nixpkgs.nixlore.dev>
In-Reply-To: <433774.patch.4bfe6c41f100@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev> <433774.patch.4bfe6c41f100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#discussion_r2278059643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
```

`nixfmt`
