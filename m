From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:41:49 +0000
Message-ID: <439408.rc2314965100@nixpkgs.nixlore.dev>
In-Reply-To: <439408.patch.a1a2f97a3712@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.patch.a1a2f97a3712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314965100
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -1,13 +1,14 @@
> [...]
> +  llvmPackages,
>    swiftPackages,
>    swift,
>    swiftpm,
>    nix-update-script,
>  }:
>  let
> -  inherit (swiftPackages) stdenv;

Do you know why this error is triggered? My best guess at the moment is something in swift-crypto, which suggests that it isn't an isolated issue and will probably come up again.
