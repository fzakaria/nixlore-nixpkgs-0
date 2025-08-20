From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Wed, 20 Aug 2025 12:23:27 +0000
Message-ID: <435239.c3206093946@nixpkgs.nixlore.dev>
In-Reply-To: <435239@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#issuecomment-3206093946
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build lixStatic
@ofborg build nnd
@ofborg build scuba
@ofborg build tests.fetchtorrent.http-link-rqbit tests.fetchtorrent.http-link-rqbit-flattened 
tests.fetchtorrent.http-link-rqbit-unflattened tests.fetchtorrent.magnet-link-rqbit tests.fetchtorrent.magnet-link-rqbit-flattened tests.fetchtorrent.magnet-link-rqbit-unflattened
