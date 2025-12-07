From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helium-browser: init at 0.7.1.1
Date: Sun, 07 Dec 2025 13:06:15 +0000
Message-ID: <468671.rc2596296113@nixpkgs.nixlore.dev>
In-Reply-To: <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
References: <468671@nixpkgs.nixlore.dev> <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468671#discussion_r2596296113
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/helium-browser/default.nix b/pkgs/applications/networking/browsers/helium-browser/default.nix
> @@ -0,0 +1,80 @@
> +nix
> +{ lib
> +, stdenv
> +, appimageTools
> +, fetchurl
> +, makeWrapper

The function arguments `stdenv` and `makeWrapper` are declared but never used in the package definition. They should be removed from the function argument list.
```suggestion
, appimageTools
, fetchurl
```
