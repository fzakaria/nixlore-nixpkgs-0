From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.21 built from source
Date: Mon, 04 Aug 2025 14:50:01 +0000
Message-ID: <429706.rc2251741034@nixpkgs.nixlore.dev>
In-Reply-To: <429706.rc2251441369@nixpkgs.nixlore.dev>
References: <429706@nixpkgs.nixlore.dev> <429706.rc2251441369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429706#discussion_r2251741034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -1,57 +1,50 @@
> [...]
> -  version = manifest.version;
> -
> -  src =
> -    let
> -      system = stdenv.hostPlatform.system;
> -    in
> -    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
> +  version = "0.1.22+${lib.substring 0 5 commit}";

With that we can also inline commit to the fetcher.
