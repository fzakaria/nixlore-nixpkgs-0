From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librejs-cmd: init at 0-unstable-2026-07-27
Date: Wed, 21 Oct 2026 01:10:59 +0000
Message-ID: <545356.c6305487173@nixpkgs.nixlore.dev>
In-Reply-To: <545356@nixpkgs.nixlore.dev>
References: <545356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545356#issuecomment-6305487173
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 545356`
Commit: [`aa74627dfec87146a1408f5a136a3c482dd1e9e2`](https://github.com/NixOS/nixpkgs/commit/aa74627dfec87146a1408f5a136a3c482dd1e9e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa74627dfec87146a1408f5a136a3c482dd1e9e2..pull/545356/head))
Merge: [`b84fcc42d912c05dc7dea56e22ae3bbbb79880d6`](https://github.com/NixOS/nixpkgs/commit/b84fcc42d912c05dc7dea56e22ae3bbbb79880d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39524696065/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2acxbfrx17qpdpd58jz1py8hkhcqgxbg-librejs-cmd-0-unstable-2026-07-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/086sml775jlygpjipkyfsnqfg7q0nfhg-librejs-cmd-0-unstable-2026-07-27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3lyml1fkgpar5bs2ja9mn8dawfipidp-librejs-cmd-0-unstable-2026-07-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- librejs-cmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- librejs-cmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- librejs-cmd
