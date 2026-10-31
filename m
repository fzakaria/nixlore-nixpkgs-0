From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-containerservice: 41.5.0 -> 41.9.0
Date: Sat, 31 Oct 2026 09:43:38 +0000
Message-ID: <501697.c6541832411@nixpkgs.nixlore.dev>
In-Reply-To: <501697@nixpkgs.nixlore.dev>
References: <501697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501697#issuecomment-6541832411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 501697`
Commit: [`ae2a715a383b449f6a62da3c851e761a67628e15`](https://github.com/NixOS/nixpkgs/commit/ae2a715a383b449f6a62da3c851e761a67628e15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae2a715a383b449f6a62da3c851e761a67628e15..pull/501697/head))
Merge: [`54705a17a8d2b76ea8c4c12c86ff05519f09110d`](https://github.com/NixOS/nixpkgs/commit/54705a17a8d2b76ea8c4c12c86ff05519f09110d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41186003834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/305v2pbw3c4xnj4g5cx8vf7lbfsj12ni-prowler-5.47.0 \
  /nix/store/pxpdmjkq6rx6cmh2llqqzqnzp8s851w8-azurefox-1.5.0-dist \
  /nix/store/5d022s5sk1r2s95drdx2hajcsc969r27-python3.14-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/cnq1liv4q1jn0qkbhc40if3kqdw71g24-prowler-5.47.0-dist \
  /nix/store/809v29lnglhmhfjpqlyisjzbgl26srn0-python3.13-azure-mgmt-containerservice-41.8.0 \
  /nix/store/9w967bqigqcpvpfkv1arh4kb21khccl9-python3.13-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/0jh47k0cdiaiajh9y7ri6a5bhg0c9i91-azurefox-1.5.0 \
  /nix/store/njn80f4slgy8hj0qdmlnzk2l6jlm2sfy-python3.14-azure-mgmt-containerservice-41.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cipl9d6dcfsz0vlbgj981ygm51qb3bqm-prowler-5.47.0 \
  /nix/store/dfnyx7960x0laxqjq23wajvrf5x01a55-prowler-5.47.0-dist \
  /nix/store/ag47gr95r1i18cisyrf6wh2h7i663vfw-azurefox-1.5.0 \
  /nix/store/5w063dvfjpmk8fs7c22n48gvf2q8b779-python3.14-azure-mgmt-containerservice-41.8.0 \
  /nix/store/vysqcxs6n8pc2v68smq1x6k4g14n9s0h-python3.13-azure-mgmt-containerservice-41.8.0 \
  /nix/store/mybcan1s4hkxif4k56qmmqf1pfpixrwm-python3.14-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/v07cy12pgy2kp0227qlp9hqvyh6cmwd8-python3.13-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/zzim9s66niyi1xjpyvfph46rdjyh0lyk-azurefox-1.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vr43zh1i9pqzlhfbm18mh0k521l49m5-azurefox-1.5.0 \
  /nix/store/k121x0gx0y3hxwnaalsv2srg8bda2dk4-python3.14-azure-mgmt-containerservice-41.8.0 \
  /nix/store/mz5p8hys8z5xcz5xzn4x64nl475ycd13-python3.13-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/rb2x2237j735973d32cmhl3q3lnd9n7r-python3.13-azure-mgmt-containerservice-41.8.0 \
  /nix/store/501qp114zpfzdzv3pl2y4dx3f1qclsf4-prowler-5.47.0-dist \
  /nix/store/sg0hni3nnidnnh6kfnpcw1zcwz9mn8dg-prowler-5.47.0 \
  /nix/store/fkiya9y5ksi8zfblwvw7zcwk5i360klw-python3.14-azure-mgmt-containerservice-41.8.0-dist \
  /nix/store/6nd2gas4jbmp2bcigs2vjwrs1594bw8a-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice
- azurefox
- prowler

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-containerservice
- azurefox
- python314Packages.azure-mgmt-containerservice
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice
