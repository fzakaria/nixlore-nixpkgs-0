From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crengine-ng: 0.9.13 -> 0.9.15
Date: Sat, 24 Oct 2026 22:30:52 +0000
Message-ID: <572476.c6390352666@nixpkgs.nixlore.dev>
In-Reply-To: <572476@nixpkgs.nixlore.dev>
References: <572476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572476#issuecomment-6390352666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572476`
Commit: [`c997da8779603086eda2b00ee9a8fee2fe59e01f`](https://github.com/NixOS/nixpkgs/commit/c997da8779603086eda2b00ee9a8fee2fe59e01f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c997da8779603086eda2b00ee9a8fee2fe59e01f..pull/572476/head))
Merge: [`e206b50fafd9c060e424e66e44ff02c78d2f10db`](https://github.com/NixOS/nixpkgs/commit/e206b50fafd9c060e424e66e44ff02c78d2f10db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138015370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpb8dwqj0ivrkqadgcyh8fpasikarx8j-crengine-ng-0.9.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1mrdjf70b5h73qy2jwz05i0jbdhgk4ir-crengine-ng-0.9.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxgcqafvswrq4qrd4nbvd68ahv31970a-crengine-ng-0.9.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crengine-ng
