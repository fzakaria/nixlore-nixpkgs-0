From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] level-zero: 1.32.0 -> 1.34.0, intel-graphics-compiler: 2.40.13 -> 2.42.6, intel-compute-runtime: 26.31.39395.13 -> 26.40.40196.8
Date: Fri, 06 Nov 2026 01:01:09 +0000
Message-ID: <583509.c6673764851@nixpkgs.nixlore.dev>
In-Reply-To: <583509@nixpkgs.nixlore.dev>
References: <583509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583509#issuecomment-6673764851
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 11 failures above also fail on Hydra for nixpkgs:unstable.

- ieda https://hydra.nixos.org/build/352019061
- piper-phonemize https://hydra.nixos.org/build/352019616
- python313Packages.piper-phonemize https://hydra.nixos.org/build/352020009
- python314Packages.piper-phonemize https://hydra.nixos.org/build/352020358
- crewai https://hydra.nixos.org/build/352040993
- python313Packages.crewai https://hydra.nixos.org/build/352042072
- python314Packages.crewai https://hydra.nixos.org/build/352042768
- python313Packages.mmcv https://hydra.nixos.org/build/352042477
- python314Packages.mmcv https://hydra.nixos.org/build/352043177
- python313Packages.tinygrad https://hydra.nixos.org/build/352020113
- python314Packages.tinygrad https://hydra.nixos.org/build/352020436
