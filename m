From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: optionally expose botan-test and test vectors
Date: Sat, 15 Nov 2025 13:17:25 +0000
Message-ID: <460893.rc2529883203@nixpkgs.nixlore.dev>
In-Reply-To: <460893.rc2529464432@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev> <460893.rc2529464432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893#discussion_r2529883203
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
> @@ -65,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>      "doc"
>      "man"
> +    "selftests"

Good catch, fixed & thanks!
