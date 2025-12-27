From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-pass: enable on darwin
Date: Sat, 27 Dec 2025 15:07:39 +0000
Message-ID: <472021.rc2649180919@nixpkgs.nixlore.dev>
In-Reply-To: <472021.rc2649016502@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev> <472021.rc2649016502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021#discussion_r2649180919
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/linux.nix b/pkgs/by-name/pr/proton-pass/linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +  lib,
> +  version,
> +  fetchurl,
> +  pname,
> +  meta,
> +}:
> +
> +stdenvNoCC.mkDerivation {

It works, and I removed because `finalAttrs` was unused, but agree that keeping it lambda encourages good standards. Reverted back to to use lambda.
