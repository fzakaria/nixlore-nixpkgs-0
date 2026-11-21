From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-problem-detector: 1.36.0 -> 1.37.0
Date: Sat, 21 Nov 2026 00:28:19 +0000
Message-ID: <590204.c7054125936@nixpkgs.nixlore.dev>
In-Reply-To: <590204@nixpkgs.nixlore.dev>
References: <590204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590204#issuecomment-7054125936
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590204`
Commit: [`d1395b683d2c4fd9ca3797e8265ff08680634a25`](https://github.com/NixOS/nixpkgs/commit/d1395b683d2c4fd9ca3797e8265ff08680634a25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1395b683d2c4fd9ca3797e8265ff08680634a25..pull/590204/head))
Merge: [`b62133d528e661503e1be0b5b33b4896dbea5988`](https://github.com/NixOS/nixpkgs/commit/b62133d528e661503e1be0b5b33b4896dbea5988)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44838332379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z40xl6l1qifq0rjn2l4kp07h40yzf4m4-node-problem-detector-1.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y63safxs8yrkgfk1n6qamsllh0n6apm-node-problem-detector-1.37.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrk9gcxizflh014xq9m2wznh9kdxyisi-node-problem-detector-1.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- node-problem-detector

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- node-problem-detector

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-problem-detector
