From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-httpd: 0.28.0 -> 0.30.0; radicle-explorer: 0-unstable-2026-10-16 -> 0-unstable-2026-10-23
Date: Fri, 23 Oct 2026 13:19:42 +0000
Message-ID: <577844.c6365830953@nixpkgs.nixlore.dev>
In-Reply-To: <577844@nixpkgs.nixlore.dev>
References: <577844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577844#issuecomment-6365830953
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577844 --tests`
Commit: [`cd678a0b41a645a9c0b3b07eba6182ec665976ac`](https://github.com/NixOS/nixpkgs/commit/cd678a0b41a645a9c0b3b07eba6182ec665976ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd678a0b41a645a9c0b3b07eba6182ec665976ac..pull/577844/head))
Merge: [`1afe06fb1500a300213981da4f644509728fcd4a`](https://github.com/NixOS/nixpkgs/commit/1afe06fb1500a300213981da4f644509728fcd4a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39957116646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7rnnlfwilxysvc5jbxw4vhsxdgvifxfl-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/hmpdvsnfwaj19bynccjhxkamav3v51zi-vm-test-run-radicle \
  /nix/store/b9bf8akqmgdcsz7w93lqnmmfkjh1flg0-radicle-httpd-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jyhg3gqc3jg2fzbqfdp0xqgk79vnz1yi-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/i0frwzwaa4q540qwfb6hr9jm1fy2rr84-radicle-httpd-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m1372q6751idz986l9h9k0kd78myplvs-radicle-explorer-0-unstable-2026-10-23 \
  /nix/store/lph48gbx1zckmg4ap842w7djg2v358l3-radicle-httpd-0.30.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
