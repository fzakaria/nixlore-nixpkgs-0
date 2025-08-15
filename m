From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 11:13:34 +0000
Message-ID: <433729.rc2278812411@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2278812411
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -18,8 +18,6 @@
>  pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>    {
>      buildInputs = [
> -      (import ./check-eval.nix)

I understand that. That doesn't mean it was necessarily the wrong version, though - the nix version to evaluate the whole thing could also have been the version "under test" already.

But that's not the point of my question. No matter whether it worked or not, it was clearly the *intention* to test **all of the nixpkgs lib tests**. Is this still covered elsewhere, because it is **not** here, right?
