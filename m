From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sat, 04 Jul 2026 22:58:41 +0000
Message-ID: <538371.rc3523971483@nixpkgs.nixlore.dev>
In-Reply-To: <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3523971483
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -174,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
>      rm node_modules/.pnpm/node_modules/exiftool-vendored.pl
>  
> -    pnpm --filter immich build
> +    pnpm --filter @immich/sdk --filter @immich/plugin-sdk --filter immich build

Same here

```suggestion
    pnpm --filter immich... build
```
