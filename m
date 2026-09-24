From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.15.2 -> 0.19.1
Date: Thu, 24 Sep 2026 11:25:30 +0000
Message-ID: <566481.rc4093042733@nixpkgs.nixlore.dev>
In-Reply-To: <566481.patch.c750bfc196a6@nixpkgs.nixlore.dev>
References: <566481@nixpkgs.nixlore.dev> <566481.patch.c750bfc196a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566481#discussion_r4093042733
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/NixOS/patchelf";
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "patchelf";
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ emo-mruczek ];

you need to add yourself to the maintainer list explicitly in `maintainers/maintainer-list.nix` - the commit's message should be `maintainers: add emo-mruczek` and it should preferably be the first commit in the PR
