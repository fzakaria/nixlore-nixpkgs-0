From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 11:23:16 +0000
Message-ID: <433729.rc2278824508@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2278824508
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -18,8 +18,6 @@
>  pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>    {
>      buildInputs = [
> -      (import ./check-eval.nix)

> all of the nixpkgs lib tests

How do you gather that? `check-eval.nix` only evaluated `misc.nix` and `systems.nix`, both of which *are* tested in the derivation (as is intended).
