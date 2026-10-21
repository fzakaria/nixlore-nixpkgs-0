From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.5226.0 -> 3.3.5828.0
Date: Wed, 21 Oct 2026 23:19:28 +0000
Message-ID: <567504.c6328734044@nixpkgs.nixlore.dev>
In-Reply-To: <567504@nixpkgs.nixlore.dev>
References: <567504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567504#issuecomment-6328734044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567504`
Commit: [`046f80445d44dcac88754305c55044dc7df97a4b`](https://github.com/NixOS/nixpkgs/commit/046f80445d44dcac88754305c55044dc7df97a4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/046f80445d44dcac88754305c55044dc7df97a4b..pull/567504/head))
Merge: [`577bfcc3f765bcfb739eaa7c94f80e886a01b77b`](https://github.com/NixOS/nixpkgs/commit/577bfcc3f765bcfb739eaa7c94f80e886a01b77b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39691800249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lcvz4zrmy3s7cx9v99gim4rqsc6r837-amazon-ssm-agent-3.3.5538.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j6dkdzbzvhhm89shhf4jhxyw3vl1dfs-amazon-ssm-agent-3.3.5538.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69ypy6s52c15zc51h9sb18857ckkrrdv-amazon-ssm-agent-3.3.5538.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-ssm-agent
