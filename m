From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: add rocm support
Date: Tue, 01 Sep 2026 14:11:13 +0000
Message-ID: <558804.rc3904975011@nixpkgs.nixlore.dev>
In-Reply-To: <558804.patch.9ecb8c7e6d61@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev> <558804.patch.9ecb8c7e6d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804#discussion_r3904975011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -267,6 +283,7 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>      inherit cudaSupport;
>      cudatoolkit = cudaPackages.cudatoolkit; # For backward compatibility only
> +    inherit rocmSupport;

Here I'd put both `{rocm,cuda}Support` variables near each other.
