From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptakube: 1.21.2 -> 1.21.4
Date: Mon, 19 Oct 2026 11:24:14 +0000
Message-ID: <575670.c6266070131@nixpkgs.nixlore.dev>
In-Reply-To: <575670@nixpkgs.nixlore.dev>
References: <575670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575670#issuecomment-6266070131
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575670`
Commit: [`13ce5cc40f3e3b96d966da298e51a4cecf20740c`](https://github.com/NixOS/nixpkgs/commit/13ce5cc40f3e3b96d966da298e51a4cecf20740c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13ce5cc40f3e3b96d966da298e51a4cecf20740c..pull/575670/head))
Merge: [`1a378f6459756070f592ab91911b367be3b5d014`](https://github.com/NixOS/nixpkgs/commit/1a378f6459756070f592ab91911b367be3b5d014)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39243829063/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z377cqny7mhrmbc21d82bqdrsjg4rsy4-aptakube-1.21.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p50jbpci92jpxiz5i766crfy8z5yb35i-aptakube-1.21.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aptakube

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aptakube
