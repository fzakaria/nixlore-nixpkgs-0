From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ubridge: 1.2.3 -> 1.3.2
Date: Tue, 20 Oct 2026 14:08:04 +0000
Message-ID: <573174.c6292801216@nixpkgs.nixlore.dev>
In-Reply-To: <573174@nixpkgs.nixlore.dev>
References: <573174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573174#issuecomment-6292801216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573174`
Commit: [`9d446af5fb5b840f3019acc58463850120ed6c1d`](https://github.com/NixOS/nixpkgs/commit/9d446af5fb5b840f3019acc58463850120ed6c1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d446af5fb5b840f3019acc58463850120ed6c1d..pull/573174/head))
Merge: [`cdd804d2931141e3e43d895f0800ff0277f4e108`](https://github.com/NixOS/nixpkgs/commit/cdd804d2931141e3e43d895f0800ff0277f4e108)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39435985101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/81kq7zafy35zl6gv62nq8ksas11xv0sb-ubridge-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y74pm8bpsws9bhz4wjwvqjmxqps3q9v0-ubridge-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ubridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ubridge

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ubridge
