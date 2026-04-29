From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 29 Apr 2026 21:25:19 +0000
Message-ID: <514826.rc3164264051@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3163962140@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3163962140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3164264051
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,209 @@
> [...]
> +                            ! -name '*.d' ! -name '*.rmeta' \
> +                            -printf '%T@ %p\n' | sort -rn | head -1 | cut -d' ' -f2-)
> +                    if [ -z "$bin" ]; then
> +                      echo "ERROR: $name binary not found under target/" >&2
> +                      exit 1
> +                    fi
> +                    cp "$bin" $out/bin/$name
> +                  done

Done.
