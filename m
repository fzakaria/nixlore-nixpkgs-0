From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 2.5.0 -> 2.5.1
Date: Tue, 11 Aug 2026 14:02:37 +0000
Message-ID: <551348.r4907046654@nixpkgs.nixlore.dev>
In-Reply-To: <551348@nixpkgs.nixlore.dev>
References: <551348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551348#pullrequestreview-4907046654
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog looks fine, and a non-comprehensive skim of the diff doesn't look risky either. on a mix of x86_64-linux and aarch64-linux, tested:
- with `tor-browser` as a standalone proxy
- with curl as a socks5 proxy to connect to clearnet sites and onion services
- running a regular onion service
- running an onion service with restricted discovery/client authorization
- as a client in a test network as part of `nixosTests.tor`

no issues observed, and that should cover most common use cases.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
