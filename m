From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: fix mail notifications
Date: Tue, 12 Aug 2025 15:50:09 +0000
Message-ID: <432753.rc2270370389@nixpkgs.nixlore.dev>
In-Reply-To: <432753.patch.5597a4f8f9f8@nixpkgs.nixlore.dev>
References: <432753@nixpkgs.nixlore.dev> <432753.patch.5597a4f8f9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432753#discussion_r2270370389
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -20,20 +25,46 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "suitenumerique";
>      repo = "docs";
>      tag = "v${version}";
>      hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
>    };
>  
> +  mail-templates = stdenv.mkDerivation (finalAttrs: {

`finalAttrs` seems unnecessary.
