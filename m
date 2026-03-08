From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sun, 08 Mar 2026 00:07:13 +0000
Message-ID: <497402.rc2900857442@nixpkgs.nixlore.dev>
In-Reply-To: <497402.rc2900694435@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.rc2900694435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900857442
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -94,16 +94,22 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
> [...]
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};
> +  #magnet-link-rqbit = {
> +  #  inherit (magnet) url;
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};

The warnings weren't wired up before. See https://github.com/NixOS/nixpkgs/pull/497402/changes/22ebb02c6abce07ff549862465d3ff7e6fbe1d27.
