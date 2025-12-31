From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.helium: init at 5.1.2
Date: Wed, 31 Dec 2025 07:37:34 +0000
Message-ID: <474865.rc2654951931@nixpkgs.nixlore.dev>
In-Reply-To: <474865.patch.c916ab72363c@nixpkgs.nixlore.dev>
References: <474865@nixpkgs.nixlore.dev> <474865.patch.c916ab72363c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474865#discussion_r2654951931
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    pytestCheckHook
> +    which
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  # Selenium doesn't support testing on all setups
> +  doCheck = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
> +

What about [darwin](https://github.com/ngi-nix/ngipkgs/blob/dfab738d4a1d00f6c1b958be29163d672badf05f/pkgs/by-name/helium/package.nix#L48)?
