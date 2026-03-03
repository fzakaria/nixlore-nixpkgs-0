From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nom fonts: use installFonts hook
Date: Tue, 03 Mar 2026 22:37:54 +0000
Message-ID: <495716.rc2880857282@nixpkgs.nixlore.dev>
In-Reply-To: <495716.rc2880415819@nixpkgs.nixlore.dev>
References: <495716@nixpkgs.nixlore.dev> <495716.rc2880415819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495716#discussion_r2880857282
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -34,22 +36,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      homepage = "https://nomfoundation.org/nom-tools/Nom-Font";
>      description = "Hán-Nôm Coded Character Set and Nom Na Tong Regular Reference Font";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.eclairevoyant ];

@bengsparks
https://github.com/user-attachments/assets/56d8f9a9-4d60-44f3-91a6-fc204ed78f86
