From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Wed, 02 Dec 2026 17:36:23 +0000
Message-ID: <594681.rc4773490833@nixpkgs.nixlore.dev>
In-Reply-To: <594681.rc4730083323@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.rc4730083323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4773490833
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -26,24 +29,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    aws-lc
> +    libgit2
>      openssl

Done
