From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.cryptography
Date: Sat, 24 Jan 2026 00:44:41 +0000
Message-ID: <482112.c3793254520@nixpkgs.nixlore.dev>
In-Reply-To: <482112@nixpkgs.nixlore.dev>
References: <482112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482112#issuecomment-3793254520
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the unreproducibility locally on master (28528e01b00d737528b90d0ccb9cd468290fdc36). It seems to be fixed with a maturin update, so I'll work on #462165.
