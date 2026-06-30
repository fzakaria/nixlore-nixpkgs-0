From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zipline: 4.6.2 -> 4.6.3
Date: Tue, 30 Jun 2026 15:14:10 +0000
Message-ID: <537085.c4845091674@nixpkgs.nixlore.dev>
In-Reply-To: <537085@nixpkgs.nixlore.dev>
References: <537085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537085#issuecomment-4845091674
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7efbcc9`](https://github.com/Defelo/nixpkgs-review-gha/commit/7efbcc95566497119992dc4dfd1df86c041d2a01))

Command: `nixpkgs-review pr 537085 -a zipline.tests`
Commit: [`00c097e840602f219d40ae60404803eadcf5d8ae`](https://github.com/NixOS/nixpkgs/commit/00c097e840602f219d40ae60404803eadcf5d8ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00c097e840602f219d40ae60404803eadcf5d8ae..pull/537085/head))
Merge: [`775ae1e82471f2d5705fcfcdf5191f46ef9b14a5`](https://github.com/NixOS/nixpkgs/commit/775ae1e82471f2d5705fcfcdf5191f46ef9b14a5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28454600405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zgc3wcdzvq2mhvqdr0rj8bfghgggaa0i-vm-test-run-zipline \
  /nix/store/9ydg35v9ifxjb4mi0hbjrk61n7cw7b25-zipline-4.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nn6j8vgixgfrn92rldl7l4s10rfn9wia-zipline-4.6.3
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
