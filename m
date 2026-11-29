From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.7.0 -> 1.7.1
Date: Sun, 29 Nov 2026 06:27:00 +0000
Message-ID: <594861.c7251861174@nixpkgs.nixlore.dev>
In-Reply-To: <594861@nixpkgs.nixlore.dev>
References: <594861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594861#issuecomment-7251861174
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594861`
Commit: [`79b542478fd9f759c0aa6747d98ee6d951cedafc`](https://github.com/NixOS/nixpkgs/commit/79b542478fd9f759c0aa6747d98ee6d951cedafc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79b542478fd9f759c0aa6747d98ee6d951cedafc..pull/594861/head))
Merge: [`51566ae3be3664a1c942348b8b52c1e79bd5ef17`](https://github.com/NixOS/nixpkgs/commit/51566ae3be3664a1c942348b8b52c1e79bd5ef17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230573990/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zq488f042vq4wi447hwmis8drydzaalg-gyroflow-1.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gyroflow

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gyroflow
