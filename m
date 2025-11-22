From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 10:44:14 +0000
Message-ID: <463804.c3566486636@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566486636
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@parisseb Feyorsh is seeing this crash on aarch64-darwin, and it reproduces on our build servers (Apple Silicon Mac Mini, but I don't know specifically which M-series CPU) for giac 1.9.0-993. On Mac, we compile it with clang 21.1.2. Full logs at https://cache.nixos.org/log/pqwqvnpsp8qg6rbsh4dl8982cgdi3hi4-giac-1.9.0-993.drv.
