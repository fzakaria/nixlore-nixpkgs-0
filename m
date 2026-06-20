From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Sat, 20 Jun 2026 10:37:47 +0000
Message-ID: <524003.rc3445989452@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422672864@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422672864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3445989452
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam/package.nix b/pkgs/by-name/op/openfoam/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +            source '$OUT_DIR/etc/bashrc'
> +          "
> +      done
> +    }
> +
> +    mkdir -p "$out/bin"
> +
> +    wrapDir "$OUT_DIR/bin"

Done, though shell completions are added by sourcing `etc/bashrc` so I don't know a good way of adding them.
