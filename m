From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-ci-broker: 0.25.0 -> 0.26.0; radicle-job: 0.4.0 -> 0.5.1
Date: Fri, 06 Mar 2026 10:11:10 +0000
Message-ID: <497154.c4010819297@nixpkgs.nixlore.dev>
In-Reply-To: <497154@nixpkgs.nixlore.dev>
References: <497154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497154#issuecomment-4010819297
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497154 -a nixosTests.radicle-ci-broker`
Commit: [`7bb34b14685787a17b7fbafe512261c52346eb0d`](https://github.com/NixOS/nixpkgs/commit/7bb34b14685787a17b7fbafe512261c52346eb0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bb34b14685787a17b7fbafe512261c52346eb0d..pull/497154/head))
Merge: [`ff62088729f77e56122b77672d9f6faf4aa8e189`](https://github.com/NixOS/nixpkgs/commit/ff62088729f77e56122b77672d9f6faf4aa8e189)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22758253806

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497154-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c49zz4179mxzkyp3crmm6d7254q6a35q-vm-test-run-radicle-ci-broker \
  /nix/store/yiwpn3aahkfhnmjhndadh42n59dq3drl-radicle-ci-broker-0.26.0 \
  /nix/store/mb7537yska3lscyba2ayabk7fgc47j8z-radicle-job-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497154-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1gg651761sp4izka29rfwmphfzgnwaii-radicle-ci-broker-0.26.0 \
  /nix/store/5cx2hsifca0hd7y6cn0dz11dbf4jk78p-radicle-job-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497154-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8wvd0gk5ximg269x5hb1wrq2i7i68l9h-radicle-ci-broker-0.26.0 \
  /nix/store/d9kbr5djxbailpsam1lvmmrl87523pdz-radicle-job-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
