From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.9.11 -> 2.2.3
Date: Thu, 20 Aug 2026 00:17:02 +0000
Message-ID: <554221.rc3817704033@nixpkgs.nixlore.dev>
In-Reply-To: <554221.patch.31c6c6666ac7@nixpkgs.nixlore.dev>
References: <554221@nixpkgs.nixlore.dev> <554221.patch.31c6c6666ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554221#discussion_r3817704033
X-GitHub-Login: gepbird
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

Interesting that these are needed at runtime (like a package manager for a GUI app?)
