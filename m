From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smoked-salmon: 0.9.7.4 -> 0.10.1
Date: Sun, 08 Mar 2026 17:42:01 +0000
Message-ID: <497942.rc2902177561@nixpkgs.nixlore.dev>
In-Reply-To: <497942.patch.a94fd5a90f17@nixpkgs.nixlore.dev>
References: <497942@nixpkgs.nixlore.dev> <497942.patch.a94fd5a90f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497942#discussion_r2902177561
X-GitHub-Login: ambroisie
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

Gotta say this is one of the most annoying formatting decisions `nixfmt` makes, in my opinion.

Anyways, no actionable issue, just venting.
