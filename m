From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwasm: 2.20 -> 2.21
Date: Wed, 11 Nov 2026 11:34:36 +0000
Message-ID: <584823.c6794719999@nixpkgs.nixlore.dev>
In-Reply-To: <584823@nixpkgs.nixlore.dev>
References: <584823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584823#issuecomment-6794719999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584823`
Commit: [`9e979f123313778580557f78e45396f13d83d139`](https://github.com/NixOS/nixpkgs/commit/9e979f123313778580557f78e45396f13d83d139) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e979f123313778580557f78e45396f13d83d139..pull/584823/head))
Merge: [`bc4d62091bdd4a6ba43a6987e2a658d0b4e40ce5`](https://github.com/NixOS/nixpkgs/commit/bc4d62091bdd4a6ba43a6987e2a658d0b4e40ce5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012743733/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42h5ij1mydwfq3a7yfpyy6hp64dznamj-jwasm-2.21-doc \
  /nix/store/jk300zhfp193n62zq97m95hnknsx1bqj-jwasm-2.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnl00nkk9f50ljx7blr4c06iyi593636-jwasm-2.21 \
  /nix/store/yid7dxbqlm5ql053icwgxxl9sl1gh9lz-jwasm-2.21-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jwasm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jwasm
