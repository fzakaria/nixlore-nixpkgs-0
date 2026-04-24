From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert zellij update: 0.44.1 -> 0.43.1
Date: Fri, 24 Apr 2026 12:39:52 +0000
Message-ID: <512995.c4313210993@nixpkgs.nixlore.dev>
In-Reply-To: <512995@nixpkgs.nixlore.dev>
References: <512995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512995#issuecomment-4313210993
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to revert it on unstable? It builds and runs fine on latest `master` / `nixpkgs-unstable` / `nixos-unstable` for me. Also stable has `rust_1_94` but the main `rust` package is still using `rust_1_91`. We'd only have to pin the rust version to `rustPackages_1_94.rustPlatform` to fix it on stable, as mentioned by mdaniels.
