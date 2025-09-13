From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move forAllSystems from flake.nix into lib
Date: Sat, 13 Sep 2025 21:57:52 +0000
Message-ID: <442438.c3288884406@nixpkgs.nixlore.dev>
In-Reply-To: <442438@nixpkgs.nixlore.dev>
References: <442438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442438#issuecomment-3288884406
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Later on we can expand that to have a creation function that is given a list of systems to make this even more generic

We have such a function: `genAttrs`.

I think roberth summarised it best here: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1366667010


Adding such a `flakeExposed` function would be a layering violation.

If you want flakes to become stable, apply pressure on (or contribute code to) nix, not nixpkgs.

PS flake-utils is awfully footgunnish, numtide even wrote a better replacement (blueprint).
