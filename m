From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 20:17:03 +0000
Message-ID: <435632.c3211953588@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#issuecomment-3211953588
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435632 -a pkgsStatic.hyfetch`
Commit: [`35acc490c5f1fab0898fb2c12201a37b87ad0461`](https://github.com/NixOS/nixpkgs/commit/35acc490c5f1fab0898fb2c12201a37b87ad0461) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35acc490c5f1fab0898fb2c12201a37b87ad0461..pull/435632/head))
Merge: [`ab6ecca98bcd6a4f9bd187a0973a4d8df08c4dda`](https://github.com/NixOS/nixpkgs/commit/ab6ecca98bcd6a4f9bd187a0973a4d8df08c4dda)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17137690613

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gdicnazklvby8sbgi3c0azilvjccvg4h-hyfetch-2.0.1 \
  /nix/store/6kjhcjjpzrr18adzwh49yqk5j49b78h3-hyfetch-2.0.1-man \
  /nix/store/mv5gmr5gxg1m69i9d6mh7cv5sr21c1jw-hyfetch-static-x86_64-unknown-linux-musl-2.0.1 \
  /nix/store/mrrdljrx18ijf6529f27rdknqgrarv17-hyfetch-static-x86_64-unknown-linux-musl-2.0.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8i4560vgvn1mjv156kn39jrpy70z7drw-hyfetch-2.0.1 \
  /nix/store/lrwqq1wq8rdx9fabdcc2kf8cin0z4lc3-hyfetch-2.0.1-man \
  /nix/store/26xgh10rd8vmm8659pyjy2lwl7m3mvv7-hyfetch-static-aarch64-unknown-linux-musl-2.0.1 \
  /nix/store/7f9z8fddsja2ilfi19r66l22ggz9s5fz-hyfetch-static-aarch64-unknown-linux-musl-2.0.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ncqwc5y1slngpzy6dnhz40r6z4mvvvia-hyfetch-2.0.1 \
  /nix/store/adk25mqd132qn7hrk79vkm8aa8ncv11d-hyfetch-2.0.1-man \
  /nix/store/3ldq43x21l2jbq227prf9qy17gf6pma8-hyfetch-static-arm64-apple-darwin-2.0.1 \
  /nix/store/lccy9nh6r9w1cqr5daf324abdg5g2mdr-hyfetch-static-arm64-apple-darwin-2.0.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- hyfetch
- hyfetch.man
- pkgsStatic.hyfetch
- pkgsStatic.hyfetch.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- hyfetch
- hyfetch.man
- pkgsStatic.hyfetch
- pkgsStatic.hyfetch.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- hyfetch
- hyfetch.man
- pkgsStatic.hyfetch
- pkgsStatic.hyfetch.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- hyfetch
- hyfetch.man
- pkgsStatic.hyfetch
- pkgsStatic.hyfetch.man
