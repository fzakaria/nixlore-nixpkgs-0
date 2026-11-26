From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 26-05-6-1 -> 26-11-0-1
Date: Thu, 26 Nov 2026 02:03:20 +0000
Message-ID: <592719.c7180413769@nixpkgs.nixlore.dev>
In-Reply-To: <592719@nixpkgs.nixlore.dev>
References: <592719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592719#issuecomment-7180413769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592719`
Commit: [`6518be216b122897f90e1c528d4c31165ee70ca8`](https://github.com/NixOS/nixpkgs/commit/6518be216b122897f90e1c528d4c31165ee70ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6518be216b122897f90e1c528d4c31165ee70ca8..pull/592719/head))
Merge: [`6584ffd357c40c2c8c1ed5185f613a0c0e147dea`](https://github.com/NixOS/nixpkgs/commit/6584ffd357c40c2c8c1ed5185f613a0c0e147dea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739217520/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivigk0hdhx9vjyk1wxf0cn0sj096lwhn-slurm-26-11-0-1 \
  /nix/store/jgclv7mcrlck1afb7qnq95n5j7cr2y0f-slurm-spank-stunnel-0.2.2 \
  /nix/store/wwg028chzsg971rlz1gxdalzli8fvbi2-slurm-spank-x11-0.2.5 \
  /nix/store/33gd79d34mj1c6303nv4jryqxx4xr405-slurm-26-11-0-1-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvygdnv787snpbqjlib4lpxkaby1zmp6-slurm-26-11-0-1 \
  /nix/store/sp780ppgll2q4vk4vaq7494p0akh4h4a-slurm-spank-x11-0.2.5 \
  /nix/store/65mi0r8agpsf83hrrynjdyxmd02l4plf-slurm-26-11-0-1-dev \
  /nix/store/zw7s014fzjhxrd2130p9j5ba7hg4l7x4-slurm-spank-stunnel-0.2.2
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.pyslurm
- python313Packages.pyslurm
- nix-scheduler-hook

  :white_check_mark: 3 packages built:

- slurm
- slurm-spank-stunnel
- slurm-spank-x11

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python314Packages.pyslurm
- python313Packages.pyslurm
- nix-scheduler-hook

  :white_check_mark: 3 packages built:

- slurm
- slurm-spank-stunnel
- slurm-spank-x11
