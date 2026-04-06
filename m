From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2026-02-14 -> 0-unstable-2026-04-04
Date: Mon, 06 Apr 2026 16:27:17 +0000
Message-ID: <506687.rc3040451691@nixpkgs.nixlore.dev>
In-Reply-To: <506687.rc3040348326@nixpkgs.nixlore.dev>
References: <506687@nixpkgs.nixlore.dev> <506687.rc3040348326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506687#discussion_r3040451691
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -36,18 +40,27 @@
> [...]
> +    inherit (finalAttrs) src;
> +    hash = "sha256-5CB5mRdmvsmTmy3PGKhCx3NZm7Et2cIwIg9vF2wA7xE=";
>    };
>  
>    postPatch = ''
>      sed -i '/iconutil/d' UI/CMakeLists.txt
>  
> +    # Can be removed when https://github.com/NixOS/nixpkgs/pull/500489 is merged.

Thanks for letting me know
