From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-clicker: 0.3.1 -> 0.4
Date: Thu, 20 Nov 2025 11:05:33 +0000
Message-ID: <463112.rc2545521410@nixpkgs.nixlore.dev>
In-Reply-To: <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
References: <463112@nixpkgs.nixlore.dev> <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463112#discussion_r2545521410
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -31,15 +32,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = {
>      description = "Wayland autoclicker";
> -    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
> +    longDescription = ''
> +      Script for auto clicking at incredibly high speeds - user must
> +      be a part of `input` group to run.
> +    '';
>      homepage = "https://github.com/phonetic112/wl-clicker";

This link is gone too
