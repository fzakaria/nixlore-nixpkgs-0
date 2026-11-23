From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Mon, 23 Nov 2026 17:33:37 +0000
Message-ID: <584346.rc4669515518@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4669515518
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> +      readmeFilename ? dictFilename,
> +      shortName ? (lib.replaceString "_" "-" (lib.toLower dictFilename)),
> +      shortDescription ? dictFilename,
> +      dictAliases ? [ ],
>      }:
>      stdenv.mkDerivation rec {
> -      version = "24.8";
> +      version = "26.2.7.3";

I wonder if we should just use whatever version libreoffice-fresh or libreoffice-still use? But then we should probably add some sort of additional checkPhase to make sure nothing breaks on updates?

Food for thought, probably not something we should address in this PR.
