From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sourcery.sourcery: 1.44.0 -> 1.46.0
Date: Fri, 23 Oct 2026 02:06:56 +0000
Message-ID: <559670.c6355661331@nixpkgs.nixlore.dev>
In-Reply-To: <559670@nixpkgs.nixlore.dev>
References: <559670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559670#issuecomment-6355661331
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559670`
Commit: [`2f60fced2fadf57458c56b9da2cd0b6575398a62`](https://github.com/NixOS/nixpkgs/commit/2f60fced2fadf57458c56b9da2cd0b6575398a62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f60fced2fadf57458c56b9da2cd0b6575398a62..pull/559670/head))
Merge: [`9725604681adf59d74cf1073dacdea8810993321`](https://github.com/NixOS/nixpkgs/commit/9725604681adf59d74cf1073dacdea8810993321)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39887412666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ik4dlpqd34i2vjhaqsyvblscgp3a3nlz-vscode-extension-sourcery-sourcery-1.46.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fg48hrgalqy6591hyvil5jq4gzvr82l2-vscode-extension-sourcery-sourcery-1.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.sourcery.sourcery

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.sourcery.sourcery
