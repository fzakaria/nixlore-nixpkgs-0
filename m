From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 12:08:32 +0000
Message-ID: <465019.rc2564741204@nixpkgs.nixlore.dev>
In-Reply-To: <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564741204
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +{ version, src, ... }:
> +
> +let
> +  # MDK SDK required by fvp plugin
> +  mdk-sdk = fetchurl {
> +    url = "https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz";

`nightly`? This has a stable hash?
