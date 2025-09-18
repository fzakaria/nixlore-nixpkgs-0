From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.3.1 -> 6.3.2
Date: Thu, 18 Sep 2025 13:29:19 +0000
Message-ID: <444020.c3307466870@nixpkgs.nixlore.dev>
In-Reply-To: <444020@nixpkgs.nixlore.dev>
References: <444020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444020#issuecomment-3307466870
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444020 -a chhoto-url.tests`
Commit: [`406030eb896f3c782cbd662c5035a68e06d86873`](https://github.com/NixOS/nixpkgs/commit/406030eb896f3c782cbd662c5035a68e06d86873) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/406030eb896f3c782cbd662c5035a68e06d86873..pull/444020/head))
Merge: [`013ce402df47f4aa1542694e4c0b3403f407a787`](https://github.com/NixOS/nixpkgs/commit/013ce402df47f4aa1542694e4c0b3403f407a787)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17829110076

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444020-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/194kn3vr931r2yf3v5xys4f56an0abkv-chhoto-url-6.3.2 \
  /nix/store/wfdibpi9xwyygnqlq0p31ij4bw8dsvm3-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444020-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5vvhjh3cadl4zsqd3z7knbx35a3lf23b-chhoto-url-6.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444020-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q986nzph8bd1ss6fy1mig65mnb08785p-chhoto-url-6.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444020-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l27xj3yzya102ksni24wz8p18s348bj1-chhoto-url-6.3.2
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

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
