From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjira: init at 2.19.2
Date: Sun, 29 Mar 2026 02:43:47 +0000
Message-ID: <504570.c4149281669@nixpkgs.nixlore.dev>
In-Reply-To: <504570@nixpkgs.nixlore.dev>
References: <504570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504570#issuecomment-4149281669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504570`
Commit: [`35f9ca6f85e0f2434bc1426c27cf561190624331`](https://github.com/NixOS/nixpkgs/commit/35f9ca6f85e0f2434bc1426c27cf561190624331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35f9ca6f85e0f2434bc1426c27cf561190624331..pull/504570/head))
Merge: [`466d190ec3824f5bd5ac816aa5fb224c2e09b069`](https://github.com/NixOS/nixpkgs/commit/466d190ec3824f5bd5ac816aa5fb224c2e09b069)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23699667447

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8ph3f0w5zi0ky5kqd8smy52qd6dmsl0-lazyjira-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90w85xhshqcylxbr0fzgaz0pd5fbbpds-lazyjira-2.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504570-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1hm973792rg7kpki5rp98p4rjphj4x9j-lazyjira-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504570-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prji9n7ps7pcrkcvwz0y6r2l9kgzi1qa-lazyjira-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazyjira

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazyjira

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lazyjira

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lazyjira
