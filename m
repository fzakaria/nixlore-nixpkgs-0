From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkly: 0.5.39 -> 0.5.41
Date: Thu, 22 Oct 2026 04:23:24 +0000
Message-ID: <573566.c6332646861@nixpkgs.nixlore.dev>
In-Reply-To: <573566@nixpkgs.nixlore.dev>
References: <573566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573566#issuecomment-6332646861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573566`
Commit: [`77fe70fa77e6aba1ad51429fae69b64af85e3db7`](https://github.com/NixOS/nixpkgs/commit/77fe70fa77e6aba1ad51429fae69b64af85e3db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77fe70fa77e6aba1ad51429fae69b64af85e3db7..pull/573566/head))
Merge: [`a4928d85f0d4b064561d15ccead0d8c2c7cd2fa3`](https://github.com/NixOS/nixpkgs/commit/a4928d85f0d4b064561d15ccead0d8c2c7cd2fa3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39431906043/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6kpwwk0l3m6d1q3zlgbvk29s728yagw-darkly-0.5.41
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34r5pa5hpzgdp9d8znl57jzq6wsbl7qm-darkly-0.5.41
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- darkly

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- darkly

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
