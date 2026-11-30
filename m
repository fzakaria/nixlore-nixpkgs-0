From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-ls: 0.5.4 -> 0.5.5
Date: Mon, 30 Nov 2026 00:15:35 +0000
Message-ID: <595166.c7265108659@nixpkgs.nixlore.dev>
In-Reply-To: <595166@nixpkgs.nixlore.dev>
References: <595166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595166#issuecomment-7265108659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595166`
Commit: [`517197e5115fde1c62af2bac63c4a7bd9d41dfc5`](https://github.com/NixOS/nixpkgs/commit/517197e5115fde1c62af2bac63c4a7bd9d41dfc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/517197e5115fde1c62af2bac63c4a7bd9d41dfc5..pull/595166/head))
Merge: [`e46bd0a7968ac0d598b14ac29a0262d375f5cb94`](https://github.com/NixOS/nixpkgs/commit/e46bd0a7968ac0d598b14ac29a0262d375f5cb94)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326598240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vljm3j1q8ravahah7ysbm5w3sdz1knx2-helm-ls-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xnwf82dy7ah5x37yfp3hikvrmxs2msvz-helm-ls-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls8iyql6bqariwna7zs9vpsmhk0jv7av-helm-ls-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- helm-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- helm-ls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- helm-ls
