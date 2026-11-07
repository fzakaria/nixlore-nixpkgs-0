From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.9.11 -> 2.2.3
Date: Sat, 07 Nov 2026 14:08:38 +0000
Message-ID: <554221.rc4502059854@nixpkgs.nixlore.dev>
In-Reply-To: <554221.rc3817704033@nixpkgs.nixlore.dev>
References: <554221@nixpkgs.nixlore.dev> <554221.rc3817704033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554221#discussion_r4502059854
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
> @@ -142,6 +151,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          bun
> +          mise
> +          ripgrep
> +          uv
> +        ]
> +      } \

These are needed at runtime,  I bundled it now.
