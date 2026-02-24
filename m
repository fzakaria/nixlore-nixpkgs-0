From: "jhult" <jhult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pagecrypt: init at 0.1.2
Date: Tue, 24 Feb 2026 18:37:42 +0000
Message-ID: <493544.rc2848911937@nixpkgs.nixlore.dev>
In-Reply-To: <493544.rc2844736319@nixpkgs.nixlore.dev>
References: <493544@nixpkgs.nixlore.dev> <493544.rc2844736319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493544#discussion_r2848911937
X-GitHub-Login: jhult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pagecrypt/package.nix b/pkgs/by-name/md/mdbook-pagecrypt/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdbook-pagecrypt";
> +  version = "0.1.2";
> +  src = fetchFromGitHub {
> +    owner = "Wybxc";
> +    repo = "mdbook-pagecrypt";
> +    rev = "v${version}";

Fixed.
