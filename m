From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uammd: init at 3.1.0
Date: Wed, 10 Jun 2026 22:06:23 +0000
Message-ID: <530093.rc3391829173@nixpkgs.nixlore.dev>
In-Reply-To: <530093.patch.3086f9f0040c@nixpkgs.nixlore.dev>
References: <530093@nixpkgs.nixlore.dev> <530093.patch.3086f9f0040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530093#discussion_r3391829173
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uammd/package.nix b/pkgs/by-name/ua/uammd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  nix-update-script,
> +
> +  cudaPackages,
> +}:
> +
> +cudaPackages.backendStdenv.mkDerivation (finalAttrs: {

This looks like a header only library, does it actually need the cuda stdenv?
