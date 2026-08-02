From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang: use wrapped versions of clang-tools
Date: Sun, 02 Aug 2026 08:00:17 +0000
Message-ID: <461994.rc3698330072@nixpkgs.nixlore.dev>
In-Reply-To: <461994.patch.ab8a6ebf62f8@nixpkgs.nixlore.dev>
References: <461994@nixpkgs.nixlore.dev> <461994.patch.ab8a6ebf62f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461994#discussion_r3698330072
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      cmake
> +    llvmPackages.clang-tools

Since this is only necessary for darwin, can you optionally include it?
