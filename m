From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [8/10]
Date: Sun, 11 Oct 2026 00:52:10 +0000
Message-ID: <567135.rc4239772035@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135#discussion_r4239772035
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      description = "For uzbek state web identity proving & key signing";
>      mainProgram = "e-imzo";
>      platforms = with lib.platforms; linux ++ darwin;
> -    homepage = "https://e-imzo.soliq.uz";
> +    homepage = "https://git.oss.uzinfocom.uz/xinux/e-imzo-manager";

It's a Rust app, not Java.
