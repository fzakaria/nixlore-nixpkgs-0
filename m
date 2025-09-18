From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 18 Sep 2025 20:39:59 +0000
Message-ID: <437723.rc2361137782@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.6f0ca9e8afd4@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.6f0ca9e8afd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361137782
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actiona/package.nix b/pkgs/by-name/ac/actiona/package.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      bluez
>      libnotify
> -    opencv
> +    opencv.cxxdev

Side-note: `lib.getFirstOutput ["cxxdev" "dev"] opencv`
