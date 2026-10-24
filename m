From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: 1.300071.0 -> 1.300074.0
Date: Sat, 24 Oct 2026 22:49:19 +0000
Message-ID: <554315.c6390525361@nixpkgs.nixlore.dev>
In-Reply-To: <554315@nixpkgs.nixlore.dev>
References: <554315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554315#issuecomment-6390525361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554315 --eval local`
Commit: [`ebdfab29c5e521054defc0ec537396bf4aedf492`](https://github.com/NixOS/nixpkgs/commit/ebdfab29c5e521054defc0ec537396bf4aedf492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebdfab29c5e521054defc0ec537396bf4aedf492..pull/554315/head))
Merge: [`a98f838ac4e496a7ce76d025ada1a0317a6ccec0`](https://github.com/NixOS/nixpkgs/commit/a98f838ac4e496a7ce76d025ada1a0317a6ccec0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137082863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gsba8g3mrsx8yjzg3g60v5xdn6lzqs2-amazon-cloudwatch-agent-1.300074.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fl0klgy7w975zjhs2najmh28r732wx5a-amazon-cloudwatch-agent-1.300074.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q97lb21rpa195j0idhppilx8n5xjzrm2-amazon-cloudwatch-agent-1.300074.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent
