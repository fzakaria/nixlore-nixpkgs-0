From: "carlostome" <carlostome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Fri, 17 Oct 2025 16:29:02 +0000
Message-ID: <452961.c3416278682@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#issuecomment-3416278682
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intend to use it in: https://github.com/IntersectMBO/formal-ledger-specifications, where we use a custom agda backend.

It is also possible to use it with `agda2hs` (see [here](https://github.com/carlostome/agda2hs/tree/use-nixpkgs-agda))

> Sounds sensible. Is this used anywhere though? If not, maybe you can add a derivation to the tests that builds something with agda2hs?

~I don't think `agda2hs` is currently part of `nixpkgs` so I don't know how feasible is that.~ It is indeed part of `haskellPackages`.
