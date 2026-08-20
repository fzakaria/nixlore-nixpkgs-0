From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.generic-builder: select matching Haddock when cross documentation is enabled
Date: Thu, 20 Aug 2026 21:21:05 +0000
Message-ID: <553415.c5361807241@nixpkgs.nixlore.dev>
In-Reply-To: <553415@nixpkgs.nixlore.dev>
References: <553415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553415#issuecomment-5361807241
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/ners/nix-wasm/blob/main/flake.nix might help as a reference

Thank you, I wasn't aware of `nix-wasm`. I really liked that it combines both wasm-target and native `shellFor`s, allowing inputs from both to coexist in the development environment. I plan to adopt that pattern.

I am working on integrating the `ghc-wasm-meta` bindists with nixpkgs's existing Haskell machinery. That exposed the issues addressed by this PR and #553410. There are other problems too, and I plan to create additional PRs after some more polishing.

I updated the PR description with how to verify the commit. For reference, it fixes this error:
> The GHC version is 9.14.1.20260731 but haddock is using GHC version 9.14.1
