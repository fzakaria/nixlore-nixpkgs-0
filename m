From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Mon, 30 Mar 2026 17:36:04 +0000
Message-ID: <498942.rc3011247867@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc3007200584@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc3007200584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3011247867
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          python3Packages.python
> +          unrar-free
> +        ]
> +      } \
> +      --set PYTHONPATH "$out/share:$program_PYTHONPATH" \
> +      --set USING_EXTERNAL_BYPASSER true \

Why does it fail to download them at runtime? Does it try to write to the Nix store?
