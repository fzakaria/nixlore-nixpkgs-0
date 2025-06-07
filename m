From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 07 Jun 2025 23:03:08 +0000
Message-ID: <331833.rc2134208677@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc1870188809@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc1870188809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134208677
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stgpytools/default.nix b/pkgs/development/python-modules/stgpytools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "stgpytools.enums"
> +    "stgpytools.exceptions"
> +    "stgpytools.functions"
> +    "stgpytools.types"
> +    "stgpytools.utils"
> +  ];
> +
> +  doCheck = false; # no tests

No, it doesn't !
