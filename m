From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 12:48:58 +0000
Message-ID: <445097.c3318806530@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318806530
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> haskellPackages.cabal2nix.outputs
[
  "out"
  "doc"
]

nix-repl> haskellPackages.cabal2nix-unstable.outputs
[
  "out"
  "doc"
  "bin"
]
```
