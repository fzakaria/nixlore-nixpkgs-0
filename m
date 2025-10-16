From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Thu, 16 Oct 2025 21:03:02 +0000
Message-ID: <428283.rc2437461485@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2437461485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,97 +1,80 @@
> [...]
> +    fetcherVersion = 1;
> +    hash = "sha256-toVWebJoh2PB4mWTulEs1iVrzEtnWtbBd6Ga2uTxU8k=";
> +  };
>  
> -  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  nativeBuildInputs = [
> +    makeWrapper
> +    typescript

I am not sure if we would rather want to use the typescript installed from pnpm.
