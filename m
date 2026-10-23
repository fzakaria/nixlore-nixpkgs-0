From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 26.4.0 -> 26.8.0
Date: Fri, 23 Oct 2026 10:05:48 +0000
Message-ID: <554104.c6362452167@nixpkgs.nixlore.dev>
In-Reply-To: <554104@nixpkgs.nixlore.dev>
References: <554104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554104#issuecomment-6362452167
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554104`
Commit: [`b67c81d53c9d90f22bd25eacf38bc987f1ae2e90`](https://github.com/NixOS/nixpkgs/commit/b67c81d53c9d90f22bd25eacf38bc987f1ae2e90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b67c81d53c9d90f22bd25eacf38bc987f1ae2e90..pull/554104/head))
Merge: [`630df3161cb4f32e177bc663c2d4c676084487c3`](https://github.com/NixOS/nixpkgs/commit/630df3161cb4f32e177bc663c2d4c676084487c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39934959920/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi6pa2gxp4qa46514zldjyg88afmw19s-skrooge-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aciz7b78930w0hsipq2l6xravclb8qyv-skrooge-26.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- skrooge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- skrooge

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
