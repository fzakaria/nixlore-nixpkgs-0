From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.108 -> 1.0.114
Date: Sun, 22 Nov 2026 09:37:02 +0000
Message-ID: <591523.c7077260986@nixpkgs.nixlore.dev>
In-Reply-To: <591523@nixpkgs.nixlore.dev>
References: <591523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591523#issuecomment-7077260986
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591523`
Commit: [`71c9c8828f39346d53f50bdfc79797052507bd02`](https://github.com/NixOS/nixpkgs/commit/71c9c8828f39346d53f50bdfc79797052507bd02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71c9c8828f39346d53f50bdfc79797052507bd02..pull/591523/head))
Merge: [`ffc0a032130efd1e79113c56df7a165ad66398d6`](https://github.com/NixOS/nixpkgs/commit/ffc0a032130efd1e79113c56df7a165ad66398d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007159021/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l19y8xcfc6k42zkcj3varv23w31dyhh1-github-copilot-cli-1.0.114
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1lzx7xp70jph3gpk9rxgbs19jjmshr2w-github-copilot-cli-1.0.114
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynjaig7i9ih5n67c1g26jcz9123i1vz2-github-copilot-cli-1.0.114
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-copilot-cli
