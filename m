From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.4 -> 6.5.5
Date: Mon, 26 Jan 2026 12:22:44 +0000
Message-ID: <483964.c3799309798@nixpkgs.nixlore.dev>
In-Reply-To: <483964@nixpkgs.nixlore.dev>
References: <483964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483964#issuecomment-3799309798
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483964 -a chhoto-url.tests`
Commit: [`5338e47a0fd5cb2f626ccd7d9660fa816c29eeb6`](https://github.com/NixOS/nixpkgs/commit/5338e47a0fd5cb2f626ccd7d9660fa816c29eeb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5338e47a0fd5cb2f626ccd7d9660fa816c29eeb6..pull/483964/head))
Merge: [`24f99292cbe241ce7d3641961c89f6362516a2bc`](https://github.com/NixOS/nixpkgs/commit/24f99292cbe241ce7d3641961c89f6362516a2bc)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21357305141

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483964-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/252fy7knkxlgyh5zmvs3dwncmr54q6iz-chhoto-url-6.5.5 \
  /nix/store/a5lsb5dd0xj03dbdghxx6zngbiv36w1w-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483964-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6030awxnf021kqypah1823n7fm6wz6rs-chhoto-url-6.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
