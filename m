From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0.15.0 -> 0.16.1
Date: Tue, 28 Oct 2025 14:25:26 +0000
Message-ID: <455465.rc2469789556@nixpkgs.nixlore.dev>
In-Reply-To: <455465.patch.f7716b24d0fe@nixpkgs.nixlore.dev>
References: <455465@nixpkgs.nixlore.dev> <455465.patch.f7716b24d0fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455465#discussion_r2469789556
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
> @@ -50,6 +57,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        figsoda
>        myypo
>      ];
> -    mainProgram = "postgrestools";
> +    mainProgram = "postgres-language-server";

It seems like upstream has finished their rename, and everything is now named `postgres-language-server`? I think it's then time to rename the package for us as well, WDYT?
