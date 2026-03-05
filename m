From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 03:54:15 +0000
Message-ID: <496253.rc2887433213@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2885137358@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2885137358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2887433213
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -61,94 +66,26 @@ rustPlatform.buildRustPackage (
> [...]
> -      rm -r $out/grammars
> +      mkdir -p $out
>        ln -s ${grammarsFarm} $out/grammars
> -      count=$(ls -1 "$out/grammars/" | wc -l)
> -      if [ "$count" -ne ${toString lockedGrammarsCount} ]; then
> -        echo "Expected ${toString lockedGrammarsCount} grammars, found $count"
> -        exit 1
> -      fi

added
