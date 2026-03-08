From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 0.6.0 -> 0.7.1
Date: Sun, 08 Mar 2026 10:39:03 +0000
Message-ID: <427320.c4018812258@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320#issuecomment-4018812258
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the rationale for merging this with known regressions caused by this without any real discussion, attempts to resolve them or notify upstream/vaguely responsible maintainers? This just means I have to waste time chasing something down that was already known.

Opened an upstream issue for secp256k1-haskell which probably causes all Haskell regressions: https://github.com/jprupp/secp256k1-haskell/issues/50
