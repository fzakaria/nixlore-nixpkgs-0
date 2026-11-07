From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] radicle-{artifact,ci-broker,desktop,httpd,job,native-ci,node}: fix build
Date: Sat, 07 Nov 2026 18:20:25 +0000
Message-ID: <584537.c6711247798@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537#issuecomment-6711247798
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ed55270`](https://github.com/Defelo/nixpkgs-review-gha/commit/ed55270fc2cd04c365b0a2c3e50d8be5e7f1ab84))

Command: `nixpkgs-review pr 584537 --tests`
Commit: [`53d59bcf52a71fbf1d58339713160aabd4e55033`](https://github.com/NixOS/nixpkgs/commit/53d59bcf52a71fbf1d58339713160aabd4e55033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53d59bcf52a71fbf1d58339713160aabd4e55033..pull/584537/head))
Merge: [`cc67257cfb4046be1af7b319dc39ecdc174dfda2`](https://github.com/NixOS/nixpkgs/commit/cc67257cfb4046be1af7b319dc39ecdc174dfda2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42395678498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h1jpqi8kl5j1cbnwhlncfy0jg81fb3f5-radicle-job-0.6.0 \
  /nix/store/xq5y44zr149bc2x23z4lblzjv7yd70s7-radicle-desktop-0.17.0 \
  /nix/store/q7x5j3sbaxdcgn4labp18isaaqqxdpip-radicle-node-basic-test \
  /nix/store/gn7xxx7wbg5adqwqhqiy0bbcf029rnxk-radicle-artifact-0.23.3 \
  /nix/store/9jc3gvlxgrwcm3qfl8adddz0k54i5l5h-radicle-httpd-0.30.0 \
  /nix/store/bsy5xd9mzv9rklhghxs5c7xf4gd7d2kd-radicle-node-1.10.3 \
  /nix/store/cb1b8ybi628zl6x85xq0jd7h68lv7whv-radicle-native-ci-0.14.0 \
  /nix/store/9isw78cqq3dkv6dsqqiisahpwvggj4k4-radicle-ci-broker-0.32.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wk9cbs3k3canrxr4zfw74yh4l5nl07nb-radicle-job-0.6.0 \
  /nix/store/wygaywpfnczpw2d93bxsyz2jryyi8p17-radicle-node-1.10.3 \
  /nix/store/zz3zb5yhhikwd05ddfm9d31qm7ijpw5y-radicle-artifact-0.23.3 \
  /nix/store/7gx832kvviajvk0ggwvhbhkwf0hxwzx3-radicle-node-basic-test \
  /nix/store/0g4xygwbr4din44aqq6ffjbdnnl7ix95-radicle-desktop-0.17.0 \
  /nix/store/c0x16p1r1kmgsjac60naq3g4qh1lkd25-radicle-ci-broker-0.32.1 \
  /nix/store/zxbimznnnvh4ngssi8cy3bqw62b4f1nq-radicle-httpd-0.30.0 \
  /nix/store/2qwypz21sqa5i2za3drzwi9zykpqk4g9-radicle-native-ci-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lzj0rpqvzkyaj91h34i6c68ns50hhzi3-radicle-ci-broker-0.32.1 \
  /nix/store/2knq3lin7n5px0dv4x7kdwzggabs0kxm-radicle-native-ci-0.14.0 \
  /nix/store/rh5pp1ryhkrccjk9w5idn5v025k8rva0-radicle-artifact-0.23.3 \
  /nix/store/55x3nhlz3bzplk16j50fz0xndfijwbx9-radicle-httpd-0.30.0 \
  /nix/store/rs9hsshy74mpias51qnw536ymbgwl1gf-radicle-node-1.10.3 \
  /nix/store/x1v6ig2fmwkfd0qi2q4p31amg7xxzs6y-radicle-job-0.6.0 \
  /nix/store/cvdhqbyz727l4zby9xjwgnh7n4inl7ks-radicle-node-basic-test \
  /nix/store/r62i38zzkxjf4gfypqn3fhxvn9618f8w-radicle-desktop-0.17.0
```
---
### `x86_64-linux`
:x: 3 packages still failing to build (also failed on master):

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-httpd.tests.radicle (radicle-node-unstable.tests.nixos-run, radicle-node.tests.nixos-run)
- radicle-tui
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 7 packages built:

- radicle-artifact
- radicle-ci-broker
- radicle-httpd
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- radicle-tui
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 7 packages built:

- radicle-artifact
- radicle-ci-broker
- radicle-httpd
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-httpd.tests.radicle (radicle-node-unstable.tests.nixos-run, radicle-node.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- radicle-tui
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 7 packages built:

- radicle-artifact
- radicle-ci-broker
- radicle-desktop
- radicle-httpd
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
:grey_question: 4 packages not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
- radicle-httpd.tests.radicle
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
