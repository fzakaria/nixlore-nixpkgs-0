From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livepeer: 0.8.10 -> 0.9.2
Date: Sun, 25 Oct 2026 12:49:28 +0000
Message-ID: <534890.c6397847202@nixpkgs.nixlore.dev>
In-Reply-To: <534890@nixpkgs.nixlore.dev>
References: <534890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534890#issuecomment-6397847202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 534890`
Commit: [`6109ad197a1475c39547030d9eb1aa6a3a36bb96`](https://github.com/NixOS/nixpkgs/commit/6109ad197a1475c39547030d9eb1aa6a3a36bb96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6109ad197a1475c39547030d9eb1aa6a3a36bb96..pull/534890/head))
Merge: [`6b445e5bc430aff2777b2b0fb0aeb6d45bc4fb14`](https://github.com/NixOS/nixpkgs/commit/6b445e5bc430aff2777b2b0fb0aeb6d45bc4fb14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40193444553/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpl0ia5sspj841mh7qqcvkmdgvw26bd9-livepeer-0.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j852mf7gdqdm8ws23ds54sbk3r2wykmr-livepeer-0.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fprxa1fjnl4ckpypkq3c05qzbxgqvhw0-livepeer-0.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livepeer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livepeer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livepeer
