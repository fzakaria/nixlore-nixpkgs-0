From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 09 Sep 2025 04:01:22 +0000
Message-ID: <440410.c3268787373@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3268787373
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could drop the only in‐tree uses of `forceLlvmCodegenBackend` from `configuration-ghc-9.6.x.nix`. Not sure whether it’d be worth keeping the function around after that. (see https://github.com/NixOS/nixpkgs/pull/440761)
