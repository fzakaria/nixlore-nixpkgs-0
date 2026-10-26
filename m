From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.22.0 -> 1.22.8
Date: Mon, 26 Oct 2026 04:16:44 +0000
Message-ID: <552062.c6408102287@nixpkgs.nixlore.dev>
In-Reply-To: <552062@nixpkgs.nixlore.dev>
References: <552062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552062#issuecomment-6408102287
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552062`
Commit: [`c0651163e21eabaa302251fb382ea8cf24f4fb10`](https://github.com/NixOS/nixpkgs/commit/c0651163e21eabaa302251fb382ea8cf24f4fb10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0651163e21eabaa302251fb382ea8cf24f4fb10..pull/552062/head))
Merge: [`962a34439942434ea83331a599d52cd3fd004d1f`](https://github.com/NixOS/nixpkgs/commit/962a34439942434ea83331a599d52cd3fd004d1f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267040486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2ds7bqsxapasfbg5wci3q4z185h6147-glooctl-1.22.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfb19rmjynfiwdzfif5f3lk7d7bbanfr-glooctl-1.22.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag3j4f4i7j314zx7y1iwi1dj2rbgjbs1-glooctl-1.22.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glooctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glooctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glooctl
