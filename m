From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.7.2 -> 0.8.0
Date: Mon, 20 Oct 2025 16:32:48 +0000
Message-ID: <452567.rc2445535528@nixpkgs.nixlore.dev>
In-Reply-To: <452567.patch.368f09753298@nixpkgs.nixlore.dev>
References: <452567@nixpkgs.nixlore.dev> <452567.patch.368f09753298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452567#discussion_r2445535528
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
> @@ -97,11 +83,12 @@ let
> [...]
>        dm-tree
> +      flax
>        jaxlib
>        optax
>        pytest-xdist
>        pytestCheckHook
> -      rlax
> +      # rlax

nit: commented out without explanation?
