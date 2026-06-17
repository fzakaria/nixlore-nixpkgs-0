From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-bin: init at 2.3.0
Date: Wed, 17 Jun 2026 19:42:02 +0000
Message-ID: <532419.rc3430978301@nixpkgs.nixlore.dev>
In-Reply-To: <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
References: <532419@nixpkgs.nixlore.dev> <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532419#discussion_r3430978301
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-bin/package.nix b/pkgs/by-name/ze/zennotes-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makeWrapper,
> +  electron_41,
> +  lib,
> +}:
> +let
> +  electron = electron_41;
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
