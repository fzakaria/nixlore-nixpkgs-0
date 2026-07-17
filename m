From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: add manpages
Date: Fri, 17 Jul 2026 14:26:11 +0000
Message-ID: <542651.rc3603880659@nixpkgs.nixlore.dev>
In-Reply-To: <542651.patch.92ce29c58df7@nixpkgs.nixlore.dev>
References: <542651@nixpkgs.nixlore.dev> <542651.patch.92ce29c58df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542651#discussion_r3603880659
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installManPage docs/wayshot.1.scd docs/wayshot.5.scd docs/wayshot.7.scd

Can this not be installed unconditionally? This does not require executing the freshly compiled binary right?
