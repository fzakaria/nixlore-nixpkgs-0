From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 06:03:44 +0000
Message-ID: <438633.rc2415656917@nixpkgs.nixlore.dev>
In-Reply-To: <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2415656917
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
> @@ -1,151 +1,196 @@
> [...]
> +          xorg.xcbutilrenderutil
> +          xorg.xcbutilwm
> +          xvidcore
> +          zlib
> +          zstd
> +          zvbi
> +        ]
> +      }:$out/opt/viber/lib $file || true

What is the motivation behind this change? embedding dependencies in the patchelf command will make them harder to work with (for example, overriding)
