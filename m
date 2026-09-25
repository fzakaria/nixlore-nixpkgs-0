From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1 (migrating from yarn to pnpm)
Date: Fri, 25 Sep 2026 19:14:23 +0000
Message-ID: <550608.rc4107837417@nixpkgs.nixlore.dev>
In-Reply-To: <550608.rc4104916592@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev> <550608.rc4104916592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608#discussion_r4107837417
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -2,180 +2,146 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit pnpm;
> +    inherit (finalAttrs) src version;
> +    pname = "marktext-monorepo";
> +
> +    fetcherVersion = 4;
> +    hash = "sha256-PNFWviNG77Bfs0R08jCUDVQ/1O/1Q82iLWK+2tYLHg0=";
> +    pnpmInstallFlags = [ "--no-frozen-lockfile" ];

Done that, thanks.
