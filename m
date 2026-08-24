From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{18,19,20,21,22}.libllvm: backport Darwin triple parsing
Date: Mon, 24 Aug 2026 12:44:07 +0000
Message-ID: <552069.c5395359884@nixpkgs.nixlore.dev>
In-Reply-To: <552069@nixpkgs.nixlore.dev>
References: <552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552069#issuecomment-5395359884
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant, because I was building this when it merged. My Mac is on golden gate, so was breaking compilation before:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552069 --package stdenvNoCC --package stdenv --package clang`
Commit: `dca5964503eceb5695619b2ee84b94536e5028ee`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- clang
- stdenv
- stdenvNoCC

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- clang
- stdenv
- stdenvNoCC
