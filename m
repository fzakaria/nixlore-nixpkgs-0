From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wla-dx: fix license, add changelog and install check
Date: Mon, 16 Nov 2026 18:42:32 +0000
Message-ID: <589068.rc4589938391@nixpkgs.nixlore.dev>
In-Reply-To: <589068.patch.c50b52dc1127@nixpkgs.nixlore.dev>
References: <589068@nixpkgs.nixlore.dev> <589068.patch.c50b52dc1127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589068#discussion_r4589938391
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
> @@ -27,10 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  doInstallCheck = true;
> +
> +  # Running an assembler without arguments prints its banner, which includes the version

running any assembler or just this assembler?


```suggestion
  # Running the program without arguments prints its banner, which includes the version
```
