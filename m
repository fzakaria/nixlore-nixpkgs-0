From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android-cli: 1.0.15498356 -> 1.1.16717390, +platform:aarch64-linux
Date: Wed, 28 Oct 2026 09:40:01 +0000
Message-ID: <579676.rc4399009579@nixpkgs.nixlore.dev>
In-Reply-To: <579676.patch.f323e437c9ea@nixpkgs.nixlore.dev>
References: <579676@nixpkgs.nixlore.dev> <579676.patch.f323e437c9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579676#discussion_r4399009579
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
> @@ -39,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>      autoPatchelfHook
>    ];
>  
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

can we also add check for aarch64, x86_64 doesn't link against gcc
