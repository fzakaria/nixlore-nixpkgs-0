From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] perlPackages.XMLSAX: fix cross-compilation; fix building on non-default perl
Date: Sun, 09 Nov 2025 05:12:14 +0000
Message-ID: <459929.c3507536129@nixpkgs.nixlore.dev>
In-Reply-To: <459929@nixpkgs.nixlore.dev>
References: <459929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459929#issuecomment-3507536129
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459929 --checkout commit --package-regex ^perl.*Packages\.XMLSAX$`
Commit: `ea84b9d482c78c56a03058aaaf10ae3430e573e6`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- perl538Packages.XMLSAX
- perl538Packages.XMLSAX.devdoc
- perlPackages.XMLSAX (perl540Packages.XMLSAX)
- perlPackages.XMLSAX.devdoc (perl540Packages.XMLSAX.devdoc)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- perl538Packages.XMLSAX
- perl538Packages.XMLSAX.devdoc
- perlPackages.XMLSAX (perl540Packages.XMLSAX)
- perlPackages.XMLSAX.devdoc (perl540Packages.XMLSAX.devdoc)

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- perl538Packages.XMLSAX
- perl538Packages.XMLSAX.devdoc
- perlPackages.XMLSAX (perl540Packages.XMLSAX)
- perlPackages.XMLSAX.devdoc (perl540Packages.XMLSAX.devdoc)

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- perl538Packages.XMLSAX
- perl538Packages.XMLSAX.devdoc
- perlPackages.XMLSAX (perl540Packages.XMLSAX)
- perlPackages.XMLSAX.devdoc (perl540Packages.XMLSAX.devdoc)

On x86_64-linux, the following succeed:
```
nix-build -A perl538Packages.XMLSAX --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }'
nix-build -A perl540Packages.XMLSAX --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }'
```
On aarch64-linux, the following succeed:
```
nix-build -A perl538Packages.XMLSAX --arg crossSystem '{ config = "riscv64-linux"; }'
nix-build -A perl540Packages.XMLSAX --arg crossSystem '{ config = "riscv64-linux"; }'
```
