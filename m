From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 27 Dec 2025 09:37:47 +0000
Message-ID: <427845.rc2649056225@nixpkgs.nixlore.dev>
In-Reply-To: <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev> <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#discussion_r2649056225
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1552,6 +1552,7 @@ in
>    szurubooru = handleTest ./szurubooru.nix { };
>    taler = handleTest ./taler { };
>    tandoor-recipes = runTest ./tandoor-recipes.nix;
> +  tandoor-recipes-media = runTest ./tandoor-recipes-media.nix { };

I believe the `{ }` are superfluous.
