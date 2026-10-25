From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: 0.93.0 -> 0.99.1
Date: Sun, 25 Oct 2026 07:19:39 +0000
Message-ID: <578411.c6394809917@nixpkgs.nixlore.dev>
In-Reply-To: <578411@nixpkgs.nixlore.dev>
References: <578411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578411#issuecomment-6394809917
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578411`
Commit: [`ebc1beca8d9153b8e84270045626b0968fe87268`](https://github.com/NixOS/nixpkgs/commit/ebc1beca8d9153b8e84270045626b0968fe87268) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebc1beca8d9153b8e84270045626b0968fe87268..pull/578411/head))
Merge: [`74767325e3f3067c463186979ba3fa6c1c062b80`](https://github.com/NixOS/nixpkgs/commit/74767325e3f3067c463186979ba3fa6c1c062b80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40171175962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fxy3r3wnlnk16kss6l3al0gs830dhxpx-claude-agent-acp-0.95.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8iknrvkq21083crazq1jzf5n24hjm1r-claude-agent-acp-0.95.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vfxwr8nylr8cfn7wrsxs05vzr66zlzc-claude-agent-acp-0.95.0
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
