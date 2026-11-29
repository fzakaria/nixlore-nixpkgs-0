From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postgres-exporter: 0.21.0 -> 0.21.1
Date: Sun, 29 Nov 2026 10:07:49 +0000
Message-ID: <594922.c7254227633@nixpkgs.nixlore.dev>
In-Reply-To: <594922@nixpkgs.nixlore.dev>
References: <594922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594922#issuecomment-7254227633
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594922`
Commit: [`bfcfd7b764824748d71e7253c9f39f5ed279f35c`](https://github.com/NixOS/nixpkgs/commit/bfcfd7b764824748d71e7253c9f39f5ed279f35c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfcfd7b764824748d71e7253c9f39f5ed279f35c..pull/594922/head))
Merge: [`394c4683a9878a63adee3311d5c47cf0e7de9311`](https://github.com/NixOS/nixpkgs/commit/394c4683a9878a63adee3311d5c47cf0e7de9311)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249775553/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0ias744s72c959szbnlzilyjh85mcbk-postgres_exporter-0.21.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh7bpxdp4rrjqm4q7fzkw7p249vw6qc3-postgres_exporter-0.21.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqaddbp0gg7nl6aify8ygl9ssd65rjhq-postgres_exporter-0.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-postgres-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-postgres-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-postgres-exporter
