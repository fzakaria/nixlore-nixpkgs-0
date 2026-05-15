From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.3.4 -> 0.3.6
Date: Fri, 15 May 2026 04:02:36 +0000
Message-ID: <520289.c4456795202@nixpkgs.nixlore.dev>
In-Reply-To: <520289@nixpkgs.nixlore.dev>
References: <520289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520289#issuecomment-4456795202
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing it gives a strange error, this seems new:

```
$ nix run github:figsoda/nixpkgs/push-osqvppysqrvw#nix-init
Enter url
❯ https://github.com/nix-community/nix-init
Enter tag or revision (defaults to v0.3.5)
❯ v0.3.5
Enter version
❯ 0.3.5
Enter pname
❯ nix-init
How should this package be built?
❯ buildRustPackage - cargoHash
Enter output path (leave as empty for the current directory)
❯ .
2026-05-15T04:00:45.773866Z ERROR nix_init::lang::rust: src/lang/rust/mod.rs:207: could not execute process `rustc -vV` (never executed)
```
