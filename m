From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.49.2 -> 3.49.6
Date: Sat, 02 May 2026 14:04:00 +0000
Message-ID: <512454.rc3176728848@nixpkgs.nixlore.dev>
In-Reply-To: <512454.patch.731afede0ec3@nixpkgs.nixlore.dev>
References: <512454@nixpkgs.nixlore.dev> <512454.patch.731afede0ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512454#discussion_r3176728848
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
> @@ -22,12 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> -  enableParallelBuilding = true;
> -
>    meta = {
>      description = "Easy-to-use offline browser / website mirroring utility";
>      homepage = "http://www.httrack.com";

```suggestion
    homepage = "https://www.httrack.com";
```
nit, feel free to disregard
