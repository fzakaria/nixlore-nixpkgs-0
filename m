From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sat, 25 Apr 2026 11:10:28 +0000
Message-ID: <513339.c4319387634@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#issuecomment-4319387634
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer pings for affected packages.

**Marked broken** (upstream needs porting to the Nix >= 2.31 C++ API):

- `nix-heuristic-gc`: @risicle @me-and

**Patched / migrated** (please sanity-check):
- `attic-client` (patch from zhaofengli/attic#332): @zhaofengli @aciceri @Defelo
- `nixd` / `nixt` (one-line `globals.hh` include patch): @inclyc @Ruixi-rebirth @Aleksanaa @redyf
- `haskellPackages.nix-serve-ng` (now defaults to the Lix backend): @sternenseemann
- `nickel` (`enableNixImport` only, default build unchanged): @felschr @matthiasbeyer @yannham
- `nix-inspect`: @bluskript
- `nix-unit` 2.30.0 → 2.34.0: @adisbladis
