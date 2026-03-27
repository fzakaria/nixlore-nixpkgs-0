From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.7.1 -> 1.8.0; radicle-node-unstable: 1.8.0-rc.3 -> 1.8.0
Date: Fri, 27 Mar 2026 17:33:05 +0000
Message-ID: <504150.c4144176410@nixpkgs.nixlore.dev>
In-Reply-To: <504150@nixpkgs.nixlore.dev>
References: <504150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504150#issuecomment-4144176410
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504150 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`f6b8bf4d8966fae8a38e72e0d81ee024a3303118`](https://github.com/NixOS/nixpkgs/commit/f6b8bf4d8966fae8a38e72e0d81ee024a3303118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6b8bf4d8966fae8a38e72e0d81ee024a3303118..pull/504150/head))
Merge: [`5e9cee0045f812d3bf959dcff1431f5926fd568d`](https://github.com/NixOS/nixpkgs/commit/5e9cee0045f812d3bf959dcff1431f5926fd568d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23657303564

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504150-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b79yp1n07sdjfh0z91zlpkyj9fpgrbx4-vm-test-run-radicle-ci-broker \
  /nix/store/nzlj2cjkp9y3gg79p6cvwqflmigc6mi5-radicle-ci-broker-0.27.0 \
  /nix/store/zdivv8hfks4clscg3yry3j11fb3qp58w-radicle-desktop-0.9.0 \
  /nix/store/g7nq1x8lnbq6gjqj70z9k9i65dlfdprj-radicle-job-0.5.2 \
  /nix/store/i4x366lzpyjdg39qyxq5br55xmji1cww-radicle-native-ci-0.13.0 \
  /nix/store/5w8f4ichsmqq672q3n7l0im7rqhhppf4-radicle-node-1.8.0 \
  /nix/store/j3d5k87c4nsxd4ad3c8xr0azghhvcbqa-radicle-node-basic-test \
  /nix/store/7c57r417w6knmgdrkvq2zaknzndgn3al-vm-test-run-radicle \
  /nix/store/q0pjfyhjfggqjb3dwpm5hw6hgyw2djl0-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504150-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4zl6z1n6ibl0pbyfrn9phx74gsfcs95h-radicle-ci-broker-0.27.0 \
  /nix/store/x11228ai0y43vl7crn9xqvi8nmv61zdd-radicle-desktop-0.9.0 \
  /nix/store/b7cz7v4hv49kbpmcwnig9slypx630ijh-radicle-job-0.5.2 \
  /nix/store/5xnqzzslh97n3rlkraya7ld3r4zbaqqz-radicle-native-ci-0.13.0 \
  /nix/store/v4y7c8n8659jdkqk33rb2n97hwygfpv1-radicle-node-1.8.0 \
  /nix/store/cvimhnv2xa7ki6baji6h5hnym1gin0s0-radicle-node-basic-test \
  /nix/store/251ah4cgp9sq1yxav4mfcgb50idpwrh2-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504150-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0zsrm18p0yjw9k11a3g30fwdkcgq902z-radicle-ci-broker-0.27.0 \
  /nix/store/23215m83b2gjcs50a1j5lmvvx7qphyad-radicle-desktop-0.9.0 \
  /nix/store/v3628scyijyn8p9z6g4p0yyrcnmay94l-radicle-job-0.5.2 \
  /nix/store/46ncphs5p90cy003zq20465zh79bkaxb-radicle-native-ci-0.13.0 \
  /nix/store/kp66lsnix1a32w85i6s8zp1dnxwak671-radicle-node-1.8.0 \
  /nix/store/7i3garcc1gb6z23g7a52kfhhg4s6ww36-radicle-node-basic-test \
  /nix/store/ldvzvqaih3a47k4ryk0fb4rbyy72jh87-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
