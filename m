From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 28 Apr 2026 03:40:52 +0000
Message-ID: <508671.c4332198924@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4332198924
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the same crash. Tested with:
```
nix run --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/2f1ec9fe15f3e5ae4adf631d685c6261ba001eac").legacyPackages.${builtins.currentSystem}.blender.override { rocmSupport = true; }' .
```
