From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Wed, 20 Aug 2025 19:55:48 +0000
Message-ID: <435278.c3207890217@nixpkgs.nixlore.dev>
In-Reply-To: <435278@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#issuecomment-3207890217
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build cargo

`rustPlatform.buildRustPackage` + `cargoHash`
@ofborg build uwc

`rustPlatform.buildRustPackage` + `cargoHash` + `postPatch`
@ofborg build rqbit

`stdenv.mkDerivation` + `rustPlatform.cargoSetupHook`
@ofborg build libchewing

`pkgsCross.musl64.rustPlatform.buildRustPackage` + `cargoHash`
@ofborg build nnd

`pkgsStatic.rustPlatform.buildRustPackage` + `cargoHash` + `sourceRoot` used inside a Python application
@ofborg build scuba

`RUSTFLAGS` specified as a list; additional `env` specified
@ofborg build cosmic-edit
