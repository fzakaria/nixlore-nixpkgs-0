From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 14:35:22 +0000
Message-ID: <528303.rc3367553630@nixpkgs.nixlore.dev>
In-Reply-To: <528303.rc3367115937@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.rc3367115937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3367553630
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    hash = "sha256-ZxdmKyq21wMxXNbae/jiayPjZu48he0sutGIc06++lI=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"z3-solver' '# "z3-solver' \
> +      --replace-fail '"patchelf' '# "patchelf'
> +

This would not work, see comments below.
