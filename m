From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.1.131 -> 6.4.138
Date: Tue, 16 Jun 2026 17:03:20 +0000
Message-ID: <532357.c4721288758@nixpkgs.nixlore.dev>
In-Reply-To: <532357@nixpkgs.nixlore.dev>
References: <532357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532357#issuecomment-4721288758
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532357`
Commit: [`2370d38af63d7911d5fab79410d819e9f09f066a`](https://github.com/NixOS/nixpkgs/commit/2370d38af63d7911d5fab79410d819e9f09f066a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2370d38af63d7911d5fab79410d819e9f09f066a..pull/532357/head))
Merge: [`51d0b295c9197476acca51c99d4a76a3e980dd23`](https://github.com/NixOS/nixpkgs/commit/51d0b295c9197476acca51c99d4a76a3e980dd23)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27630088128/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4c6zs5h714vrgrfrrcdx12vbf9i1k7q8-msfpc-1.4.5 \
  /nix/store/lvpry7cpjhz954yzznpffg731ylaxgr4-metasploit-framework-6.4.138 \
  /nix/store/y51iivwvagszgy6mzc5iykpq95ki10m1-armitage-unstable-2022-12-05 \
  /nix/store/yynfzkyqzwnmgq7s8np0si5gxjxyxbd9-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d49hbbk3qnrq35cl0q22w4wfl74cd7zq-social-engineer-toolkit-8.0.3 \
  /nix/store/0lnsdwn087qhqcpjqhxqam00wwhsf3hb-metasploit-framework-6.4.138 \
  /nix/store/nbkdkgqf5rq6shxhak3mgwpc5vq55gj3-armitage-unstable-2022-12-05 \
  /nix/store/y46g9zbj9n86cl4bx2y2v9jbm4v77xk6-msfpc-1.4.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yb4hjkwyivpy9b65fz8sb3gmcrc0a7j3-metasploit-framework-6.4.138 \
  /nix/store/4cb61mi6c9aalzhm7cgkc8ccd5h0gswf-social-engineer-toolkit-8.0.3 \
  /nix/store/gm95hcvcyfj990v8j7y493xwa6pnwf6d-msfpc-1.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9h8a1za6byd38xz4q8ysw0b7kx3zpimz-metasploit-framework-6.4.138 \
  /nix/store/vkyqkvcm0nawsy6ldfh0a1hkzmbgf4lj-msfpc-1.4.5 \
  /nix/store/an699jcqnmaszkah99819awkzg34dim3-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- armitage
:white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- armitage
:white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit
