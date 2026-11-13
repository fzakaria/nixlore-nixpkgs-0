From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openfga-sdk: 0.10.5 -> 0.11.0
Date: Fri, 13 Nov 2026 07:30:38 +0000
Message-ID: <587435.c6846969060@nixpkgs.nixlore.dev>
In-Reply-To: <587435@nixpkgs.nixlore.dev>
References: <587435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587435#issuecomment-6846969060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587435`
Commit: [`713409a726a997700c2494d3510d03d45f13a344`](https://github.com/NixOS/nixpkgs/commit/713409a726a997700c2494d3510d03d45f13a344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/713409a726a997700c2494d3510d03d45f13a344..pull/587435/head))
Merge: [`5c344b6798a56198b98a2d3252891c2e76047a9d`](https://github.com/NixOS/nixpkgs/commit/5c344b6798a56198b98a2d3252891c2e76047a9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43385083826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9bqcpmsj4d6rqkpxia3irv8dw2chyh58-python3.14-openfga-sdk-0.10.6-dist \
  /nix/store/c4m6wwx81x8cmv4afivzv4vjchwqj518-python3.13-openfga-sdk-0.10.6-dist \
  /nix/store/7wp7g17s5fkcnfyh3bxfmipi2jnqqklg-python3.14-openfga-sdk-0.10.6 \
  /nix/store/qwvv2c275syw8r6vndagdwxzw3yhs85p-python3.13-openfga-sdk-0.10.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cij1sbr7f9cmf99g05wrxzkl6b99l2rz-python3.14-openfga-sdk-0.10.6-dist \
  /nix/store/y7rnzrqvxywicvlcj4qfmc9cml5pp8ay-python3.13-openfga-sdk-0.10.6 \
  /nix/store/5a5qcvl3hj7nk2651mi8j3s0069mr0bp-python3.14-openfga-sdk-0.10.6 \
  /nix/store/573fznxr01sph8gn9x1vlcyy3fbn0vcy-python3.13-openfga-sdk-0.10.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivmaalcclh7k4jsphkcdlaf36v6kgxak-python3.13-openfga-sdk-0.10.6 \
  /nix/store/sa5mhzzb0m82i9qlg64hqpjb5csyqncy-python3.13-openfga-sdk-0.10.6-dist \
  /nix/store/5gy65mnc25v1hw8nvxb59hs2r8f8blib-python3.14-openfga-sdk-0.10.6-dist \
  /nix/store/4jnhprj13k845d72nswjixa53m2qdd3h-python3.14-openfga-sdk-0.10.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.openfga-sdk
- python313Packages.openfga-sdk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.openfga-sdk
- python314Packages.openfga-sdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.openfga-sdk
- python314Packages.openfga-sdk
