From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyssh: 20261016 -> 20261101
Date: Sat, 07 Nov 2026 09:11:20 +0000
Message-ID: <583927.c6704901585@nixpkgs.nixlore.dev>
In-Reply-To: <583927@nixpkgs.nixlore.dev>
References: <583927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583927#issuecomment-6704901585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583927`
Commit: [`67213435883fc008473ca859df150a0890131a33`](https://github.com/NixOS/nixpkgs/commit/67213435883fc008473ca859df150a0890131a33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67213435883fc008473ca859df150a0890131a33..pull/583927/head))
Merge: [`9f1e0d74178e899669627811775a89e436877799`](https://github.com/NixOS/nixpkgs/commit/9f1e0d74178e899669627811775a89e436877799)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357786215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7f93q9b4qfc2llblgf7mcxcmfp5hsmh-tinyssh-20261101
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5irykgjxgm55mknqqbw8lx7dk091r23-tinyssh-20261101
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1snn7hcs5nlmviijggjn9x2fq9bprp3f-tinyssh-20261101
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tinyssh
