From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 11:02:56 +0000
Message-ID: <585467.rc4718581374@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718581374
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -20,113 +22,105 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          esac
> +          regcode_var="$regcode"
> +          if test "$region" = british; then
> +            regcode_var=en-gb
> +          fi
> +
> +          # --variants selects only those variant levels, without the base list.
> +          for s in 35 40 50 60 65 70 80 85; do

Where are these numbers coming from? It'd be useful to have a comment here explaining how/why these numbers were picked, so if they need to be updated again in future, people know what's going on.
