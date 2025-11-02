From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sun, 02 Nov 2025 14:52:46 +0000
Message-ID: <427845.rc2484852194@nixpkgs.nixlore.dev>
In-Reply-To: <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev> <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#discussion_r2484852194
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1448,6 +1447,7 @@ in
>    tayga = runTest ./tayga.nix;
>    technitium-dns-server = runTest ./technitium-dns-server.nix;
>    teeworlds = runTest ./teeworlds.nix;
> +  tandoor-recipes-media = handleTest ./tandoor-recipes-media.nix { };

We can use `runTest` here
