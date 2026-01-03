From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: fix build
Date: Sat, 03 Jan 2026 19:16:26 +0000
Message-ID: <476659.rc2659096085@nixpkgs.nixlore.dev>
In-Reply-To: <476659.rc2659081840@nixpkgs.nixlore.dev>
References: <476659@nixpkgs.nixlore.dev> <476659.rc2659081840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476659#discussion_r2659096085
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
> @@ -66,12 +66,20 @@ stdenv.mkDerivation {
> [...]
> +      name = "use-the-glew-cmake-target.patch";
> +      url = "https://github.com/svenstaro/dwarf_fortress_unfuck/commit/abd2961836ace8cf6277ceff997b02704c6edd7a.patch";
> +      hash = "sha256-2VS/Mvhl6oLoMcH4x3hX9RO0VrHha8hhkdKwN0ZfUTs=";
> +    })
>    ];
>  
>    postPatch = ''
>      # https://github.com/svenstaro/dwarf_fortress_unfuck/pull/27

Hmm many even removed since the pr is merged upstream
