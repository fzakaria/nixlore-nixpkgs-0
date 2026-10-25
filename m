From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-metrics-server: 0.6.4 -> 0.9.1
Date: Sun, 25 Oct 2026 04:23:56 +0000
Message-ID: <541472.c6393402761@nixpkgs.nixlore.dev>
In-Reply-To: <541472@nixpkgs.nixlore.dev>
References: <541472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541472#issuecomment-6393402761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541472 --eval local`
Commit: [`a2e4136824204364c4f712c55c0e3038a14c6557`](https://github.com/NixOS/nixpkgs/commit/a2e4136824204364c4f712c55c0e3038a14c6557) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2e4136824204364c4f712c55c0e3038a14c6557..pull/541472/head))
Merge: [`d8dd3e85f0fbb63e8ca9a793644c0b98353d2f11`](https://github.com/NixOS/nixpkgs/commit/d8dd3e85f0fbb63e8ca9a793644c0b98353d2f11)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40160374838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ydfk826vqn5rcpy11137sdigp632x81-kubernetes-metrics-server-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9965ainwk7xzi1h3isaic6jjydj2cfr-kubernetes-metrics-server-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-metrics-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-metrics-server

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubernetes-metrics-server
