From: "urocylus" <urocylus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-clicker: 0.3.1 -> 0.4
Date: Thu, 20 Nov 2025 03:21:16 +0000
Message-ID: <463112.rc2544204700@nixpkgs.nixlore.dev>
In-Reply-To: <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
References: <463112@nixpkgs.nixlore.dev> <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463112#discussion_r2544204700
X-GitHub-Login: urocylus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -18,9 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "phonetic112";
> +    owner = "phoneticalb";
>      repo = "wl-clicker";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-HuUK1kkqIdB5SdcewJ1J8elzqrFaFWC3BRV3GgcasTU=";

Should this not have changed?
