From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Tue, 23 Sep 2025 08:48:01 +0000
Message-ID: <445289.rc2371609571@nixpkgs.nixlore.dev>
In-Reply-To: <445289.rc2371282757@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev> <445289.rc2371282757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#discussion_r2371609571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "domcyrus";
> +    repo = "rustnet";
> +    tag = "v${version}";
> +    hash = "sha256-x+B9YvxVOGqwdGSCDfnp2uCgDugSEMCGk4sCckhrWr8=";
> +  };
> +
> +  cargoLock = {

nixpkgs disable ifd: https://nix.dev/manual/nix/2.26/language/import-from-derivation
