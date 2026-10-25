From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.108.0 -> 1.108.1
Date: Sun, 25 Oct 2026 00:02:26 +0000
Message-ID: <577495.c6391178193@nixpkgs.nixlore.dev>
In-Reply-To: <577495@nixpkgs.nixlore.dev>
References: <577495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577495#issuecomment-6391178193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577495`
Commit: [`cf77a9cebf20503a1780cd7773c149d864630362`](https://github.com/NixOS/nixpkgs/commit/cf77a9cebf20503a1780cd7773c149d864630362) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf77a9cebf20503a1780cd7773c149d864630362..pull/577495/head))
Merge: [`8dc9772655e1396d78042e11be4fbba016a420a5`](https://github.com/NixOS/nixpkgs/commit/8dc9772655e1396d78042e11be4fbba016a420a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144712439/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ggigyx6959m3akyh4wkbjy19kvh3wzb-amazon-ecs-agent-1.108.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mmvpxqzd3zwy2wcxnr3y6zqigdm6xv8-amazon-ecs-agent-1.108.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ecs-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ecs-agent
