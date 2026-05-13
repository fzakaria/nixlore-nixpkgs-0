From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dealers-choice: init at 0.0.15
Date: Wed, 13 May 2026 01:11:39 +0000
Message-ID: <509887.rc3230812585@nixpkgs.nixlore.dev>
In-Reply-To: <509887.patch.3ffd81949163@nixpkgs.nixlore.dev>
References: <509887@nixpkgs.nixlore.dev> <509887.patch.3ffd81949163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509887#discussion_r3230812585
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dealers-choice/package.nix b/pkgs/by-name/de/dealers-choice/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dealers-choice";
> +  version = "0.0.13";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Dealer-s-Choice/dealers-choice/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

Should have been more specific, please substitute `finalAttrs.pname` everywhere it appears in the file.
