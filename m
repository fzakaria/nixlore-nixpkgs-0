From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 20:58:45 +0000
Message-ID: <533961.rc3525623605@nixpkgs.nixlore.dev>
In-Reply-To: <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525623605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
> @@ -62,6 +62,15 @@ stdenv.mkDerivation rec {
> [...]
> +  qtWrapperArgs = [
> +    "--add-flags"
> +    "--common-elements-dir=${placeholder "out"}/share/qelectrotech/elements"
> +    "--add-flags"
> +    "--common-tbt-dir=${placeholder "out"}/share/qelectrotech/titleblocks"
> +    "--add-flags"
> +    "--lang-dir=${placeholder "out"}/share/qelectrotech/lang"
> +  ];

Definitly I'd put the previous comment's changes in the 2nd commit.
