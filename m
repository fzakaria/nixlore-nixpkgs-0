From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Tue, 04 Nov 2025 03:19:55 +0000
Message-ID: <456527.c3483603071@nixpkgs.nixlore.dev>
In-Reply-To: <456527@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#issuecomment-3483603071
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs.system` is specifically meaningful ([15.4k uses](https://github.com/search?type=code&q=lang:nix+NOT+is:fork+%24%7Bpkgs.system%7D)!),

"Lots of uses" != sensible. Cargo culting is a thing.
There are up to three systems involved in a compilation stage, knowing which one you're using is actually important (flakes' questionable design notwithstanding). Though `targetPlatform` is [often not so relevant](https://discourse.nixos.org/t/frustrations-about-splicing/49607/21?u=waffle8946).

FWIW I've always advised using the full form, knowing that `pkgs.system` is deprecated.
