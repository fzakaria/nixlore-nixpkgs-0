From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libloot: 0.25.5 -> 0.29.6; limo: unbreak with newer libloot
Date: Sun, 25 Oct 2026 21:05:22 +0000
Message-ID: <575387.rc4372416455@nixpkgs.nixlore.dev>
In-Reply-To: <575387.rc4372171156@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev> <575387.rc4372171156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387#discussion_r4372416455
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +    # https://github.com/limo-app/limo/issues/190
> +    # https://github.com/limo-app/limo/pull/191
> +    ./libloot-compat.patch
> +
>      # fix build on gcc16
>      ./fix-gcc16.patch
>    ];

Oh, I didn't notice where I was putting the patch. But it seems like the GCC16 patch was also misplaced.
I'll fix it in a bit.
