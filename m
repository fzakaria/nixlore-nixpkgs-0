From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Wed, 14 Jan 2026 22:31:59 +0000
Message-ID: <480141.rc2692299571@nixpkgs.nixlore.dev>
In-Reply-To: <480141.rc2692229954@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.rc2692229954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2692299571
X-GitHub-Login: dyegoaurelio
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

I was assuming this happened because I changed a nix file on the same commit that I changed `ci/pinned.json` https://github.com/NixOS/nixpkgs/pull/480141/commits/a49ab602684ab373229b918c0b61d40b7722b131
