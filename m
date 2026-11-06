From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos: 1.51.1 -> 1.52.0
Date: Fri, 06 Nov 2026 01:51:53 +0000
Message-ID: <583617.c6674701020@nixpkgs.nixlore.dev>
In-Reply-To: <583617@nixpkgs.nixlore.dev>
References: <583617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583617#issuecomment-6674701020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583617`
Commit: [`c2dcc9e72527362a1df6f07b95d361a7098ae6f8`](https://github.com/NixOS/nixpkgs/commit/c2dcc9e72527362a1df6f07b95d361a7098ae6f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2dcc9e72527362a1df6f07b95d361a7098ae6f8..pull/583617/head))
Merge: [`23adb8a1bf385bfd6c2b52f6130ecbeedda8d126`](https://github.com/NixOS/nixpkgs/commit/23adb8a1bf385bfd6c2b52f6130ecbeedda8d126)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145112899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qnry1r8lqbqrmhpxjgs0nj83sa5viia-typos-1.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45ynzrl9mgyn2r9fchf9jr9jr24qyjgh-typos-1.52.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4dc4h984zv9dha8z0rzchpamkkfw9xv1-typos-1.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- typos
