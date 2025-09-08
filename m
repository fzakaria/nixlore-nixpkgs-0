From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: add shell completions
Date: Mon, 08 Sep 2025 04:05:50 +0000
Message-ID: <441089.rc2329085069@nixpkgs.nixlore.dev>
In-Reply-To: <441089.rc2329069743@nixpkgs.nixlore.dev>
References: <441089@nixpkgs.nixlore.dev> <441089.rc2329069743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441089#discussion_r2329085069
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taplo/package.nix b/pkgs/by-name/ta/taplo/package.nix
> @@ -29,6 +31,13 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = lib.optional withLsp "lsp";
>  
> +  postInstall = ''

Thank you for the review. I have implemented this.
