From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-izone: 1.3.12 -> 2.1.2
Date: Thu, 12 Nov 2026 16:01:24 +0000
Message-ID: <587049.c6828716373@nixpkgs.nixlore.dev>
In-Reply-To: <587049@nixpkgs.nixlore.dev>
References: <587049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587049#issuecomment-6828716373
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587049`
Commit: [`d1b0557ab6ea77d7eab226d43521b59d91e20eca`](https://github.com/NixOS/nixpkgs/commit/d1b0557ab6ea77d7eab226d43521b59d91e20eca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1b0557ab6ea77d7eab226d43521b59d91e20eca..pull/587049/head))
Merge: [`34bf92586b18597da31e9574ba257805e59b9071`](https://github.com/NixOS/nixpkgs/commit/34bf92586b18597da31e9574ba257805e59b9071)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43252684238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0496567n00a3qh525hm2gcf7wx4vsj2k-homeassistant-test-izone-2026.10.4 \
  /nix/store/81yw29kp523mjpd1z4ywwmfi1731l0k9-python3.14-python-izone-2.1.0-dist \
  /nix/store/r4rh7ilms516phfp224jd7sdf1dd3whj-python3.14-python-izone-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aqfg4f5rb5s2df7nw6nnvh3750s56qam-python3.14-python-izone-2.1.0 \
  /nix/store/cbkn2v86r3lslmm6dzbz46snpvam071a-homeassistant-test-izone-2026.10.4 \
  /nix/store/zq1k59p0wxb96ml1v8ipsla4i6dzfv34-python3.14-python-izone-2.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y797byncihyyniydhl4m8fa9b7vss3pk-python3.14-python-izone-2.1.0-dist \
  /nix/store/k7jwwwxavw0dqsyg1q74a0axj83pbzw0-python3.14-python-izone-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.python-izone
- tests.home-assistant-components.izone

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.python-izone
- tests.home-assistant-components.izone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.python-izone
