From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 3.11.0 -> 3.11.1
Date: Sat, 08 Aug 2026 13:54:21 +0000
Message-ID: <550485.c5226406860@nixpkgs.nixlore.dev>
In-Reply-To: <550485@nixpkgs.nixlore.dev>
References: <550485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550485#issuecomment-5226406860
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 550485`
Commit: [`defd937660b01c503f56b9b4e8243425a8bd3ce6`](https://github.com/NixOS/nixpkgs/commit/defd937660b01c503f56b9b4e8243425a8bd3ce6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/defd937660b01c503f56b9b4e8243425a8bd3ce6..pull/550485/head))
Merge: [`774fc70c8e014b164dff134fc74d1aabda582286`](https://github.com/NixOS/nixpkgs/commit/774fc70c8e014b164dff134fc74d1aabda582286)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/31260267007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rf9a7gqh7nzk9mmmmwj4jssy8q815gwl-nuclei-3.11.1 \
  /nix/store/2fm91cw79hwyy94z9p0fbvdnvkmzq5rb-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hnvmwlzb96bjg6kj5hz87nx3vgkx6jbn-config-nix-unit \
  /nix/store/pw1psca5mi64m6rl89jc789qsmj80hpc-nuclei-3.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vf7qlknrfvsv3cmv4nfjpm5kd8kxxghy-nuclei-3.11.1 \
  /nix/store/cp692khihr5ndlf493w5565wn9ks5i4r-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nuclei
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nuclei
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nuclei
- tests.config-nix-unit
