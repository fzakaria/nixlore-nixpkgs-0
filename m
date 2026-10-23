From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: 2026.0328.0 -> 2026.0730.0
Date: Fri, 23 Oct 2026 15:26:57 +0000
Message-ID: <547660.c6368424751@nixpkgs.nixlore.dev>
In-Reply-To: <547660@nixpkgs.nixlore.dev>
References: <547660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547660#issuecomment-6368424751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547660`
Commit: [`ffb48cbffba3dba27721c06e8074f0b4861ce8cb`](https://github.com/NixOS/nixpkgs/commit/ffb48cbffba3dba27721c06e8074f0b4861ce8cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffb48cbffba3dba27721c06e8074f0b4861ce8cb..pull/547660/head))
Merge: [`c38c1a0538144f8b083398b4fcecc3bfdf031e6f`](https://github.com/NixOS/nixpkgs/commit/c38c1a0538144f8b083398b4fcecc3bfdf031e6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39972154035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pmlf1clsha6cfzfar6qgy6x34r9d3gj-endlessh-go-2026.0730.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h64v01z8vibaqgx96dackfdcnr5n0p45-endlessh-go-2026.0730.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- endlessh-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- endlessh-go

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- endlessh-go
