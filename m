From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: unvendor system libs
Date: Fri, 30 Oct 2026 02:45:07 +0000
Message-ID: <571131.rc4419968258@nixpkgs.nixlore.dev>
In-Reply-To: <571131.patch.4a7dd73fbbdd@nixpkgs.nixlore.dev>
References: <571131@nixpkgs.nixlore.dev> <571131.patch.4a7dd73fbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571131#discussion_r4419968258
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix
> @@ -37,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    libgit2

Also missing zstd
