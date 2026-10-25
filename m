From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: 2.4.1 -> 2.5.0
Date: Sun, 25 Oct 2026 09:27:51 +0000
Message-ID: <578387.c6395946116@nixpkgs.nixlore.dev>
In-Reply-To: <578387@nixpkgs.nixlore.dev>
References: <578387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578387#issuecomment-6395946116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578387`
Commit: [`c2eef0e0ea8870e956484f1a64708f1c79debbea`](https://github.com/NixOS/nixpkgs/commit/c2eef0e0ea8870e956484f1a64708f1c79debbea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2eef0e0ea8870e956484f1a64708f1c79debbea..pull/578387/head))
Merge: [`e34cd898349f73ca3145cf91c5d62ada93263dc3`](https://github.com/NixOS/nixpkgs/commit/e34cd898349f73ca3145cf91c5d62ada93263dc3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40171377110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20yzhkbicl6rr6ks3bhvpi10fgvcih0p-garage-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgczc00m8k4cf599vrb2ar96vh3h8rdz-garage-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- garage_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- garage_2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- garage_2
