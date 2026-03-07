From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:14:21 +0000
Message-ID: <497402.rc2900695043@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900695043
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -116,16 +122,20 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
> [...]
> +  #  inherit (unflattened) postFetch;
> +  #};
> +  #magnet-link-rqbit-unflattened = {
> +  #  inherit (magnet) url;
> +  #  backend = "rqbit";
> +  #  flatten = false;
> +  #  inherit (unflattened) postFetch;
> +  #};

Ditto re not needing to disable these tests.
