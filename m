From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Wed, 14 Jan 2026 22:05:00 +0000
Message-ID: <480141.rc2692229954@nixpkgs.nixlore.dev>
In-Reply-To: <480141.patch.d4b8a5ba37f9@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.patch.d4b8a5ba37f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2692229954
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned.json b/ci/pinned.json
> @@ -9,9 +9,9 @@
>        },
>        "branch": "nixpkgs-unstable",
>        "submodules": false,
> -      "revision": "ee09932cedcef15aaf476f9343d1dea2cb77e261",
> -      "url": "https://github.com/NixOS/nixpkgs/archive/ee09932cedcef15aaf476f9343d1dea2cb77e261.tar.gz",
> -      "hash": "1xz5pa6la2fyj5b1cfigmg3nmml11fyf9ah0rnr4zfgmnwimn2gn"
> +      "revision": "61db79b0c6b838d9894923920b612048e1201926",

If https://github.com/NixOS/nixpkgs/actions/runs/21008093204/job/60396670477?pr=480141 is to be believed, then the new nixpkgs revision has nix versions with a hash consistency regression of some kind; some outPaths have unexpectedly changed when compared to the currently pinned nixpkgs.

@NixOS/nix-team any insight?

Also cc @wolfgangwalther who authored this ratchet check in https://github.com/NixOS/nixpkgs/pull/427724 (sorry to ping, I know you've stepped back from CI stuff).
