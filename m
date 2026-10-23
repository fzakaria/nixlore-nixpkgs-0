From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-eslint: 3.0.15 -> 3.1.4
Date: Fri, 23 Oct 2026 07:32:32 +0000
Message-ID: <555273.c6359880287@nixpkgs.nixlore.dev>
In-Reply-To: <555273@nixpkgs.nixlore.dev>
References: <555273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555273#issuecomment-6359880287
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555273`
Commit: [`23129fb5031f7cd75b4405f0fa81ed84ffc82b5a`](https://github.com/NixOS/nixpkgs/commit/23129fb5031f7cd75b4405f0fa81ed84ffc82b5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23129fb5031f7cd75b4405f0fa81ed84ffc82b5a..pull/555273/head))
Merge: [`5f240a783dd99f245b9fb8d08d52ee93135ecf20`](https://github.com/NixOS/nixpkgs/commit/5f240a783dd99f245b9fb8d08d52ee93135ecf20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39918022659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qn2n6df490h5pabv9krz8ari51v80ia0-coc-eslint-3.1.4 \
  /nix/store/n9cvvra3zbdf6lbmq3irp1jhwm340pq3-vimplugin-coc-eslint-3.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1n4xknhs4mllzxppwyv2bz365h2as2jh-vimplugin-coc-eslint-3.1.4 \
  /nix/store/hcim23m2xla70c424qkr89n8cz4q1zgc-coc-eslint-3.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkq82kp5hd0w5z2jq5hpn82v1mx0jahf-vimplugin-coc-eslint-3.1.4 \
  /nix/store/32rhd6r0005nj5hx88q6n526znzsq3wc-coc-eslint-3.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-eslint
- vimPlugins.coc-eslint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-eslint
- vimPlugins.coc-eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-eslint
- vimPlugins.coc-eslint
