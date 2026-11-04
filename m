From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-periphery: 2.5.1 -> 2.5.2
Date: Wed, 04 Nov 2026 19:39:13 +0000
Message-ID: <583280.rc4472406620@nixpkgs.nixlore.dev>
In-Reply-To: <583280.rc4471953368@nixpkgs.nixlore.dev>
References: <583280@nixpkgs.nixlore.dev> <583280.rc4471953368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583280#discussion_r4472406620
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-periphery/package.nix b/pkgs/by-name/c-/c-periphery/package.nix
> @@ -5,27 +5,21 @@
>    cmake,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (_finalAttrs: {

Nothing, sorry for the noise. Here is the minimal set of required changes.
