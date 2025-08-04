From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.21 built from source
Date: Mon, 04 Aug 2025 13:10:01 +0000
Message-ID: <429706.rc2251441369@nixpkgs.nixlore.dev>
In-Reply-To: <429706.patch.3779d87a6102@nixpkgs.nixlore.dev>
References: <429706@nixpkgs.nixlore.dev> <429706.patch.3779d87a6102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429706#discussion_r2251441369
X-GitHub-Login: aaronjheng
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

```suggestion
  version = "0.1.21-unstable-2025-07-06";
```
