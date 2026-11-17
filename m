From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: generate cacerts from cacert
Date: Tue, 17 Nov 2026 18:02:52 +0000
Message-ID: <577093.rc4603692698@nixpkgs.nixlore.dev>
In-Reply-To: <577093.rc4501513029@nixpkgs.nixlore.dev>
References: <577093@nixpkgs.nixlore.dev> <577093.rc4501513029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577093#discussion_r4603692698
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -75,145 +77,168 @@ let
> [...]
> +          binaryBytecode
> +          binaryNativeCode
> +        ];
> +      };
> +    }
> +    // lib.optionalAttrs regenerateCacerts {
> +      # keytool must already be patched when postFixup regenerates cacerts
> +      dontAutoPatchelf = true;

Sorry for the delay, I've made this change now, thanks.
