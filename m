From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.34 -> 4.38M3
Date: Sun, 16 Nov 2025 14:02:39 +0000
Message-ID: <462225.rc2531976767@nixpkgs.nixlore.dev>
In-Reply-To: <462225.patch.f73c533616f7@nixpkgs.nixlore.dev>
References: <462225@nixpkgs.nixlore.dev> <462225.patch.f73c533616f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462225#discussion_r2531976767
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -9,29 +9,29 @@
> [...]
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "swt";
> -  version = "4.34";
> -  fullVersion = "${finalAttrs.version}-202411201800";
> -
> +  version = "4.38M3";
> +  # do not use `finalAttrs.version` below, as the URL would never exist

This comment is a complete sentence, so begin with a uppercase letter and end with a full stop.
```suggestion
  # Do not use `finalAttrs.version` below, as the URL would never exist.
```
