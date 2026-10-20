From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: 0.88.0 -> 0.93.0
Date: Tue, 20 Oct 2026 15:28:44 +0000
Message-ID: <572868.c6294536464@nixpkgs.nixlore.dev>
In-Reply-To: <572868@nixpkgs.nixlore.dev>
References: <572868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572868#issuecomment-6294536464
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572868`
Commit: [`933e4c48c59be04ccee4b4e0c6bd1a842cc70585`](https://github.com/NixOS/nixpkgs/commit/933e4c48c59be04ccee4b4e0c6bd1a842cc70585) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/933e4c48c59be04ccee4b4e0c6bd1a842cc70585..pull/572868/head))
Merge: [`394d39389df4844e69712f337f982d1db95a5153`](https://github.com/NixOS/nixpkgs/commit/394d39389df4844e69712f337f982d1db95a5153)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39447041504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m96q1iy9h7sxm6k9w334yjzfy2c3dlx4-claude-agent-acp-0.93.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/727733l5fnbdz97bvwyjx3b6kxa14qim-claude-agent-acp-0.93.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4041wagz972r4ipcaadsr9y59w19yqj9-claude-agent-acp-0.93.0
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
