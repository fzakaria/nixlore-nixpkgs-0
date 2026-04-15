From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.118.0 -> 0.121.0
Date: Wed, 15 Apr 2026 00:16:51 +0000
Message-ID: <509068.rc3083234542@nixpkgs.nixlore.dev>
In-Reply-To: <509068.rc3071447579@nixpkgs.nixlore.dev>
References: <509068@nixpkgs.nixlore.dev> <509068.rc3071447579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509068#discussion_r3083234542
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -24,18 +25,38 @@
> [...]
> +          substituteInPlace .cargo-checksum.json \
> +            --replace "$oldHash" "$(sha256sum build.rs | cut -d " " -f 1)"
> +        fi
> +      fi
> +
> +      popd
> +    done
> +  '';

Nice, this can be resolved, I think. @delafthi mind giving the whole PR a review as well (or merging if you can)? :)
