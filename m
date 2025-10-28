From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dua: 2.32.0 -> 2.32.2, use finalAttrs pattern, adopt
Date: Tue, 28 Oct 2025 22:21:21 +0000
Message-ID: <456578.c3458794827@nixpkgs.nixlore.dev>
In-Reply-To: <456578@nixpkgs.nixlore.dev>
References: <456578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456578#issuecomment-3458794827
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456578`
Commit: [`67d6a2f6a02e5db78e8092cd424719ca671431f9`](https://github.com/NixOS/nixpkgs/commit/67d6a2f6a02e5db78e8092cd424719ca671431f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67d6a2f6a02e5db78e8092cd424719ca671431f9..pull/456578/head))
Merge: [`a557ec574ee329e25be5c3facc82e6dde1ce745a`](https://github.com/NixOS/nixpkgs/commit/a557ec574ee329e25be5c3facc82e6dde1ce745a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18890540639

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456578-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y9p66dqmw5jdjmv0rj4samd7y869znj2-dua-2.32.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456578-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dqqayg6j66lnqcfphmkm75lc97hi0iq4-dua-2.32.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456578-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2cs6jll7ai3xhl9r51dpbiqs2jna4mmm-dua-2.32.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456578-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qk065ngsva9vkscw43p3h4s9zmr4rwll-dua-2.32.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
