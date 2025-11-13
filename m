From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Thu, 13 Nov 2025 23:59:18 +0000
Message-ID: <428369.rc2525296475@nixpkgs.nixlore.dev>
In-Reply-To: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2525296475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -50,17 +88,16 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals stdenv.cc.isClang [ stdenv.cc.cc.libllvm ];
>  
>    buildInputs = [
> -    capstone
>      freetype
>      onetbb
> +    libffi

Nit: keep sorted.
