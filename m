From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Sat, 28 Nov 2026 14:58:43 +0000
Message-ID: <579758.rc4727539495@nixpkgs.nixlore.dev>
In-Reply-To: <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev> <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#discussion_r4727539495
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -80,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      desktop-file-utils
>      cmake
>      ninja
> +    lld

`lld` can be dropped, here and from the function arguments. See https://github.com/SpikeHD/Dorion/pull/552.
