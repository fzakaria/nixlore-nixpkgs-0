From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: 0.93.0 -> 0.99.1
Date: Thu, 29 Oct 2026 22:58:08 +0000
Message-ID: <578411.c6510477980@nixpkgs.nixlore.dev>
In-Reply-To: <578411@nixpkgs.nixlore.dev>
References: <578411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578411#issuecomment-6510477980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578411`
Commit: [`d9245569b409d1b742b55ba4d04d28221d166a40`](https://github.com/NixOS/nixpkgs/commit/d9245569b409d1b742b55ba4d04d28221d166a40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9245569b409d1b742b55ba4d04d28221d166a40..pull/578411/head))
Merge: [`92a53b3996be3f09c270d724da0bc838c53a31b6`](https://github.com/NixOS/nixpkgs/commit/92a53b3996be3f09c270d724da0bc838c53a31b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40969077567/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v87761d6gnvx6j6y40j483gginc9lvqd-claude-agent-acp-0.99.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ly9pnvjn9pijn8a150qcygaj9iqjrvm8-claude-agent-acp-0.99.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2sz9l40c5smri9iqz1k6d00wlaybz4g-claude-agent-acp-0.99.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- claude-agent-acp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- claude-agent-acp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- claude-agent-acp
