From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.05] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1, radicle-job: init at 0.3.0, fetchRadiclePatch: init
Date: Sat, 11 Oct 2025 20:20:43 +0000
Message-ID: <451097.c3393635943@nixpkgs.nixlore.dev>
In-Reply-To: <451097@nixpkgs.nixlore.dev>
References: <451097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451097#issuecomment-3393635943
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451097 -a nixosTests.radicle-ci-broker`
Commit: [`4125234d776a991bbf1e1e7bf970ceac073890cf`](https://github.com/NixOS/nixpkgs/commit/4125234d776a991bbf1e1e7bf970ceac073890cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4125234d776a991bbf1e1e7bf970ceac073890cf..pull/451097/head))
Merge: [`bea6406b6fd241a8697ada7168f179421d73cbdf`](https://github.com/NixOS/nixpkgs/commit/bea6406b6fd241a8697ada7168f179421d73cbdf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18433818837

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451097-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2yn5gdnmqy5wsgi1108bd08sla97kf60-vm-test-run-radicle-ci-broker \
  /nix/store/qy9m1if36kvgxja72306n5gqpdb09i6c-nixpkgs-manual \
  /nix/store/s8wfi95yslg2jlv3i92ab1xa73kjfkxx-radicle-ci-broker-0.21.0 \
  /nix/store/kpl1myzfla84vpgcmxgrssy8kmqg8ygc-radicle-job-0.3.0 \
  /nix/store/9y4gvpbkvddhpjvib7bhabavzaxwgxrp-radicle-native-ci-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451097-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2vj6jaczdlj1z78zhm04w31i4nyy7ywx-nixpkgs-manual \
  /nix/store/mm6rg8bd7zzijw64cdaxlr1znvv28xdp-radicle-ci-broker-0.21.0 \
  /nix/store/ss77ln72fk7w1vrvs71wv2xvb9zlsf6n-radicle-job-0.3.0 \
  /nix/store/z8wiwqbpdfaqxaqk9is0xkr9v46831hs-radicle-native-ci-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451097-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/18r83qbdvdnrxy7iz9rm4xibrmf77vqf-nixpkgs-manual \
  /nix/store/c9vs82h12ax11px9119qkfg00037979s-radicle-ci-broker-0.21.0 \
  /nix/store/mp9im82zx9xncm8480gi7nr5mcv578d0-radicle-job-0.3.0 \
  /nix/store/9ry6fg6cab0k5w4lk3hbawaghnajkr5k-radicle-native-ci-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451097-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p3gqmnw275skdzb63jzdrdkdipm6df7a-nixpkgs-manual \
  /nix/store/nmvm4s7yax2lmy4grxhp28anfffwrbzc-radicle-ci-broker-0.21.0 \
  /nix/store/a2si7vm2z44k1q7sdbbi54q01rajy36q-radicle-job-0.3.0 \
  /nix/store/vxf3v4gar9wrw8smjcxn3z2nw94nqsch-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- radicle-ci-broker
- radicle-job
- radicle-native-ci

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- radicle-ci-broker
- radicle-job
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- radicle-ci-broker
- radicle-job
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- radicle-ci-broker
- radicle-job
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
