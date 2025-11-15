From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: optionally expose botan-test and test vectors
Date: Sat, 15 Nov 2025 02:24:23 +0000
Message-ID: <460893.rc2529464432@nixpkgs.nixlore.dev>
In-Reply-To: <460893.patch.dc52cea1cdfb@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev> <460893.patch.dc52cea1cdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893#discussion_r2529464432
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
> @@ -65,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>      "doc"
>      "man"
> +    "selftests"

I guess build would fail with `exposeSelftests = false` because it is empty?
