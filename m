From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiscsi: Enable -Wno-error flags on riscv
Date: Sun, 05 Apr 2026 16:27:21 +0000
Message-ID: <506988.rc3037061815@nixpkgs.nixlore.dev>
In-Reply-To: <506988.rc3037060130@nixpkgs.nixlore.dev>
References: <506988@nixpkgs.nixlore.dev> <506988.rc3037060130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506988#discussion_r3037061815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiscsi/package.nix b/pkgs/by-name/li/libiscsi/package.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  env = lib.optionalAttrs (stdenv.hostPlatform.is32bit || stdenv.hostPlatform.isDarwin) {
> +  env = lib.optionalAttrs (stdenv.hostPlatform.is32bit || stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isRiscV) {

i foolishly assumed that vim autofmt was going to work ^^'
