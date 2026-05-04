From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engine_7: fix `meta.mainProgram`
Date: Mon, 04 May 2026 10:08:51 +0000
Message-ID: <516204.rc3180781249@nixpkgs.nixlore.dev>
In-Reply-To: <516204.patch.0b6da52a2e10@nixpkgs.nixlore.dev>
References: <516204@nixpkgs.nixlore.dev> <516204.patch.0b6da52a2e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516204#discussion_r3180781249
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
> @@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://www.prisma.io/";
>      license = lib.licenses.asl20;
>      platforms = lib.platforms.unix;
> -    mainProgram = "prisma";
> +    mainProgram = "schema-engine";

I think it might actually make more sense to just drop this field completely.
