From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-storage: 24.0.1 -> 25.3.0
Date: Sun, 25 Oct 2026 14:52:24 +0000
Message-ID: <524114.c6399132151@nixpkgs.nixlore.dev>
In-Reply-To: <524114@nixpkgs.nixlore.dev>
References: <524114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524114#issuecomment-6399132151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524114`
Commit: [`e9bac31c42f1edeb5a4cc6ffec428450e9646eb1`](https://github.com/NixOS/nixpkgs/commit/e9bac31c42f1edeb5a4cc6ffec428450e9646eb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9bac31c42f1edeb5a4cc6ffec428450e9646eb1..pull/524114/head))
Merge: [`50a4a4ae921079f2de96ac523fa88e442951cc3c`](https://github.com/NixOS/nixpkgs/commit/50a4a4ae921079f2de96ac523fa88e442951cc3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40199811238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dr4xp930svxzazyvybsirscq3zilrfi-python3.13-azure-mgmt-storage-25.2.0 \
  /nix/store/cn7j1c273jnpjgdv6v9gxdq4d0vp5a1l-prowler-5.45.0 \
  /nix/store/i6cymn6dr607a4lhljwi58z60lsz7kdw-prowler-5.45.0-dist \
  /nix/store/72c356zx7djjr8jlkcbpp9dh4va0xqs2-scoutsuite-5.14.0-dist \
  /nix/store/pc67hnsja7mk8ykci4h8zjv3f3zkmsa5-python3.14-azure-mgmt-storage-25.2.0 \
  /nix/store/ifh5xf0f88ki0jm7973f9apl11551pgw-python3.13-azure-mgmt-storage-25.2.0-dist \
  /nix/store/dxh51msf0nwfbrwjm0v3b16k49zk1xa7-azurefox-1.5.0 \
  /nix/store/k3kpbnl26517am42xg4n23laxv9iwp7i-scoutsuite-5.14.0 \
  /nix/store/5flrp7v8k2g9306b796j9l3hq3v5iyr2-python3.14-azure-mgmt-storage-25.2.0-dist \
  /nix/store/c6xz4d2q2ih87vdkh2fb5ibgv5y6zyvs-azurefox-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9g6p0wr0smv3084397w7ssbn0lshmdps-azurefox-1.5.0-dist \
  /nix/store/62vy4k2s71vfgg0razwzqlrphbljh11r-azurefox-1.5.0 \
  /nix/store/6qqx7d1mmvmqrhykv5qxddz8vd4y4cri-scoutsuite-5.14.0-dist \
  /nix/store/r5k3m1islb1q525h5ixn43zi03ic843g-scoutsuite-5.14.0 \
  /nix/store/iqiiyv74pqdi42w3cfkrg3q430fmsfnz-python3.14-azure-mgmt-storage-25.2.0-dist \
  /nix/store/il65hsznmchpv71ciak835pvm9c5scy8-python3.13-azure-mgmt-storage-25.2.0 \
  /nix/store/s8rdahyrh5a9bqk299ldjvma5dwzz5nh-prowler-5.45.0-dist \
  /nix/store/6kk5r5rxfrppn4zab0ywmvnh14pvywas-prowler-5.45.0 \
  /nix/store/9gmcfxhm96w9ckaq3d6vagk5rbjhy901-python3.14-azure-mgmt-storage-25.2.0 \
  /nix/store/mv2jpiw9yjv8fwai7l7xyxgv0qvxpgq4-python3.13-azure-mgmt-storage-25.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyxf94949kcsa0r624krcj6pbpz4an8k-azurefox-1.5.0 \
  /nix/store/006950ky0qphjmrb3zb130lbn4lxii8q-scoutsuite-5.14.0 \
  /nix/store/rf8clzgjndf2fqfn2imr39411v7lv5vm-prowler-5.45.0-dist \
  /nix/store/swwww1sphpl6plp8bzw3c2wa4zxl0ph3-prowler-5.45.0 \
  /nix/store/k9ms9qcl590clfai6qbprdws221l66lk-scoutsuite-5.14.0-dist \
  /nix/store/in5w734ary6y8m98s81z14qd236f3zcp-python3.13-azure-mgmt-storage-25.2.0 \
  /nix/store/b4xqqjmv3gq9bsybvvzqdpyxdq3pcsv7-python3.14-azure-mgmt-storage-25.2.0-dist \
  /nix/store/w45vxra5mn5z7rawkw0zg154ppnwbgws-python3.14-azure-mgmt-storage-25.2.0 \
  /nix/store/jd970jhphcjabmgzim9qrvg6pna635wh-python3.13-azure-mgmt-storage-25.2.0-dist \
  /nix/store/lwndnc8iy2hlr9qy5pjn2j5yhzmrl24a-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 5 packages built:

- azurefox
- python314Packages.azure-mgmt-storage
- scoutsuite
- python313Packages.azure-mgmt-storage
- prowler

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-mcp
- aks-mcp-server
- azure-cli

  :white_check_mark: 5 packages built:

- azurefox
- python314Packages.azure-mgmt-storage
- scoutsuite
- python313Packages.azure-mgmt-storage
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 5 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage
- scoutsuite
