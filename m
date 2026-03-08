From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smoked-salmon: 0.9.7.4 -> 0.10.1
Date: Sun, 08 Mar 2026 20:09:03 +0000
Message-ID: <497942.rc2902352027@nixpkgs.nixlore.dev>
In-Reply-To: <497942.rc2902177561@nixpkgs.nixlore.dev>
References: <497942@nixpkgs.nixlore.dev> <497942.rc2902177561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497942#discussion_r2902352027
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
> @@ -37,38 +37,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    setuptools
> -    torf
> -    tqdm
> -    transmission-rpc
> -    unidecode
> -    wheel
> -  ];
> +  dependencies =

Having an `=` without anything after it does look a bit weird. But if that's what `nixfmt` demands I won't try to fight it 😄
