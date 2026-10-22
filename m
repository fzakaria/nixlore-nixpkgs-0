From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-core: 1.15.45 -> 1.15.51
Date: Thu, 22 Oct 2026 18:57:31 +0000
Message-ID: <562485.c6348814765@nixpkgs.nixlore.dev>
In-Reply-To: <562485@nixpkgs.nixlore.dev>
References: <562485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562485#issuecomment-6348814765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562485`
Commit: [`188d7bdd31b8de9583ad524e6533470905107045`](https://github.com/NixOS/nixpkgs/commit/188d7bdd31b8de9583ad524e6533470905107045) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/188d7bdd31b8de9583ad524e6533470905107045..pull/562485/head))
Merge: [`380c9549e7b7f52a5d4adca501ca27d269b04619`](https://github.com/NixOS/nixpkgs/commit/380c9549e7b7f52a5d4adca501ca27d269b04619)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39833981562/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdv2crrga2zf8s2ci1wfr4k016jrdi12-python3.13-crewai-core-1.15.21-dist \
  /nix/store/fygaa97dxv0q2vrxaa3h88ms0pc1am87-python3.14-crewai-core-1.15.21 \
  /nix/store/a1wg0qs09wz9krbq24fm4jqwxq8yzgav-python3.13-crewai-core-1.15.21 \
  /nix/store/wgdm7ppf3mfnm5vmg8lppiff9w4j0r6n-python3.14-crewai-core-1.15.21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fzjnw650a9clcl3nlxdhgpxawmc8rac-python3.13-crewai-core-1.15.21-dist \
  /nix/store/2mj2dmk27wl0sas6xms6pachqhm7jsja-python3.13-crewai-core-1.15.21 \
  /nix/store/bgasz98gdsdfr5idw65kb3ib5y0y510s-python3.14-crewai-core-1.15.21 \
  /nix/store/hwzg5b87vbbiyhdsg3gd63cqr6vvcz7w-python3.14-crewai-core-1.15.21-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqdl76lh7ia1dk4wq1ql6ycah8mk28pj-python3.14-crewai-core-1.15.21 \
  /nix/store/w82nz0pvnh02dk918qc4rmawsxf7ivy3-python3.14-crewai-core-1.15.21-dist \
  /nix/store/h9p1s66mca92ax6qx0z57psbn4b7cqk9-python3.13-crewai-core-1.15.21 \
  /nix/store/gaica2wpbqyp0g7ibsdp9dc6fbq4dnya-python3.13-crewai-core-1.15.21-dist
```
---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- crewai
- python314Packages.crewai
- python313Packages.crewai

  :x: 2 packages failed to build:

- python313Packages.crewai-cli
- python314Packages.crewai-cli

  :white_check_mark: 2 packages built:

- python313Packages.crewai-core
- python314Packages.crewai-core

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python314Packages.crewai
- crewai
- python313Packages.crewai

  :x: 2 packages failed to build:

- python313Packages.crewai-cli
- python314Packages.crewai-cli

  :white_check_mark: 2 packages built:

- python313Packages.crewai-core
- python314Packages.crewai-core

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.crewai-cli
- python314Packages.crewai-cli

  :white_check_mark: 2 packages built:

- python313Packages.crewai-core
- python314Packages.crewai-core
