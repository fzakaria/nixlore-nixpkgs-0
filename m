From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sops: 3.12.0 -> 3.12.1
Date: Tue, 24 Feb 2026 10:49:18 +0000
Message-ID: <492967.c3950807658@nixpkgs.nixlore.dev>
In-Reply-To: <492967@nixpkgs.nixlore.dev>
References: <492967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492967#issuecomment-3950807658
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492967`
Commit: [`b6ad490e1808fd416ae28b9335df4e0c25b1d417`](https://github.com/NixOS/nixpkgs/commit/b6ad490e1808fd416ae28b9335df4e0c25b1d417) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6ad490e1808fd416ae28b9335df4e0c25b1d417..pull/492967/head))
Merge: [`3b66f74beeadae8bcfa08d0e6eb21a2ecf64e31a`](https://github.com/NixOS/nixpkgs/commit/3b66f74beeadae8bcfa08d0e6eb21a2ecf64e31a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22347272428

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492967-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h70dfs3ndyx8c5hyh4pmjp4cznjlwxzp-github-to-sops-2.0.0 \
  /nix/store/27l9rhslv4d2h4q0cjkshdxwvq8sxrk4-github-to-sops-2.0.0-dist \
  /nix/store/23narpi4q8nhparyp59rwffla2hh9n4q-helm-secrets-4.6.10 \
  /nix/store/grd1kybw5zssfmdchi0m37bpz8m1685n-sops-3.12.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492967-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6hzykd4dpk7m8fddzvl9lpywz7ivdf2z-github-to-sops-2.0.0 \
  /nix/store/70rajljn3lqrwl92yhqv7iqs2j935686-github-to-sops-2.0.0-dist \
  /nix/store/s37kizjp76c9iqz5ms1jdj7ci5axidxi-helm-secrets-4.6.10 \
  /nix/store/3mhxfvvd5xyxbyjkhpgbd1vgb3ixi2ql-sops-3.12.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492967-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fyzk514rydmhp87zs37xwrsv3snp8wrh-github-to-sops-2.0.0 \
  /nix/store/kf5si0x2jn60cmxwqv2rhbxfsxnccx6d-github-to-sops-2.0.0-dist \
  /nix/store/c8dm1zbqilrjj4cbqckq2didxx37nxwz-helm-secrets-4.6.10 \
  /nix/store/mmn1b32mf6n9alsshm791m3gb0wvwiyb-sops-3.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- github-to-sops
- github-to-sops.dist
- kubernetes-helmPlugins.helm-secrets
- sops
