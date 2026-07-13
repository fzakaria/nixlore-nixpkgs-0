From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: add patch for package-lock.json
Date: Mon, 13 Jul 2026 14:05:25 +0000
Message-ID: <540955.rc3571285691@nixpkgs.nixlore.dev>
In-Reply-To: <540955.rc3568664358@nixpkgs.nixlore.dev>
References: <540955@nixpkgs.nixlore.dev> <540955.rc3568664358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540955#discussion_r3571285691
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -36,7 +36,11 @@ buildNpmPackage (finalAttrs: {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
>  
> -  npmDepsHash = "sha256-DvQM9Kr9Hc7/1OEZadZ1GvpAjfRmbdIcA6UDuFBQ+vo=";
> +  patches = [
> +    ./npm-lock-fix-3.1.0.patch

Done in c4e5debe78e7
