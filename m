From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Sun, 01 Feb 2026 03:22:42 +0000
Message-ID: <433695.rc2750465383@nixpkgs.nixlore.dev>
In-Reply-To: <433695.rc2750463297@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.rc2750463297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2750465383
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake/fake.nix b/flake/fake.nix
> @@ -0,0 +1,13 @@
> +let
> +  flake-compat = import (
> +    builtins.fetchTarball {
> +      url = "https://git.lix.systems/lix-project/flake-compat/archive/549f2762aebeff29a2e5ece7a7dc0f955281a1d1.tar.gz";

Also what's the plan for maintaining this input? Maybe we should integrate this with CI's `ci/pinned.json` so that bumping the CI pins also bumps the flake-compat input.
