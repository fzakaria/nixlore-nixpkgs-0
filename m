From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swagger-typescript-api: 13.6.5 -> 13.7.2
Date: Wed, 29 Apr 2026 08:16:42 +0000
Message-ID: <514358.rc3159511360@nixpkgs.nixlore.dev>
In-Reply-To: <514358.patch.da99a94413fa@nixpkgs.nixlore.dev>
References: <514358@nixpkgs.nixlore.dev> <514358.patch.da99a94413fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514358#discussion_r3159511360
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
> @@ -22,19 +22,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>      nativeBuildInputs = [
>        bun
>        writableTmpDirAsHomeHook
>      ];
>  
>      dontConfigure = true;
> +    dontPatchShebangs = true;

should we document why?
