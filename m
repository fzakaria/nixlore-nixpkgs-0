From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-credential-helpers: 0.9.9 -> 0.9.12
Date: Thu, 22 Oct 2026 06:08:37 +0000
Message-ID: <572299.c6334033266@nixpkgs.nixlore.dev>
In-Reply-To: <572299@nixpkgs.nixlore.dev>
References: <572299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572299#issuecomment-6334033266
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572299`
Commit: [`5287f34ed968c4bef13cceec5bb8f92b82d2786b`](https://github.com/NixOS/nixpkgs/commit/5287f34ed968c4bef13cceec5bb8f92b82d2786b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5287f34ed968c4bef13cceec5bb8f92b82d2786b..pull/572299/head))
Merge: [`c933550ea24b097876ce822f5fd0125e9e1c5321`](https://github.com/NixOS/nixpkgs/commit/c933550ea24b097876ce822f5fd0125e9e1c5321)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39731027221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp8xgl5gf3fqwhagvw20h1kc6pn17lr9-docker-credential-helpers-0.9.12 \
  /nix/store/sxgfb15s3iyfkvdqsgqm7zvdn0kvbx6b-dockerfile-pin-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lsg8accqzn42hk45543zsjv48ln2jil6-dockerfile-pin-1.5.0 \
  /nix/store/9zjwhqi5d02milcc9s7zh77jrvy0fpmn-docker-credential-helpers-0.9.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89jx8wmv7mwla44s8pjzk68xk5wx5i3d-dockerfile-pin-1.5.0 \
  /nix/store/w7q7qsalrjmxp937rwyj887waakazmmw-docker-credential-helpers-0.9.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- docker-credential-helpers
- dockerfile-pin

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- docker-credential-helpers
- dockerfile-pin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- docker-credential-helpers
- dockerfile-pin
