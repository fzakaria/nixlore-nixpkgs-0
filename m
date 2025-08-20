From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Wed, 20 Aug 2025 15:08:12 +0000
Message-ID: <435278.c3206810526@nixpkgs.nixlore.dev>
In-Reply-To: <435278@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#issuecomment-3206810526
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nnd
@ofborg build scuba
@ofborg build tests.fetchtorrent.http-link-rqbit tests.fetchtorrent.http-link-rqbit-flattened 
tests.fetchtorrent.http-link-rqbit-unflattened tests.fetchtorrent.magnet-link-rqbit tests.fetchtorrent.magnet-link-rqbit-flattened tests.fetchtorrent.magnet-link-rqbit-unflattened
