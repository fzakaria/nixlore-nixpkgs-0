From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uammd: init at 3.1.0
Date: Thu, 11 Jun 2026 06:53:11 +0000
Message-ID: <530093.rc3393879759@nixpkgs.nixlore.dev>
In-Reply-To: <530093.rc3391829173@nixpkgs.nixlore.dev>
References: <530093@nixpkgs.nixlore.dev> <530093.rc3391829173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530093#discussion_r3393879759
X-GitHub-Login: GaetanLepage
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

No it doesn't, but I explicitly chose to be extra safe. Do you think that it's overkilled?
