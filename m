From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha: 2.7.0 -> 2.8.2; nezha-agent: 2.4.0 -> 2.5.0; nezha-theme-admin: 2.6.1 -> 2.7.1
Date: Sat, 28 Nov 2026 08:19:46 +0000
Message-ID: <594464.c7236511780@nixpkgs.nixlore.dev>
In-Reply-To: <594464@nixpkgs.nixlore.dev>
References: <594464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594464#issuecomment-7236511780
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594464`
Commit: [`3a8a0475eb7712fa5d867ab536ec3b6c2594b2a0`](https://github.com/NixOS/nixpkgs/commit/3a8a0475eb7712fa5d867ab536ec3b6c2594b2a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a8a0475eb7712fa5d867ab536ec3b6c2594b2a0..pull/594464/head))
Merge: [`e4f9370e2e999394b0589c4cd8cff36fac05d2a4`](https://github.com/NixOS/nixpkgs/commit/e4f9370e2e999394b0589c4cd8cff36fac05d2a4)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46124276831/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/lyc9awr78ni296r1d3jiai4mbrhlgx4p-nezha-2.8.0 \
  /nix/store/5ri9jn6d6l33a515g5034ghc43y6bykw-nezha-theme-admin-2.7.0 \
  /nix/store/af1qrp26d64mxw8grq28aaj78jwp72hk-nezha-agent-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/0911xh4hiqi47if06sm8i76pfr92cy2q-nezha-2.8.0 \
  /nix/store/cxvxbpj91xzc9gi8aa9yy969i5h10mry-nezha-theme-admin-2.7.0 \
  /nix/store/bas8z81y8ccxqk6lhz0ryas4m3i8gdpz-nezha-agent-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/9vmpyhh5zp6ipirwq5bl6c0d9yi7cir7-nezha-2.8.0 \
  /nix/store/hbqgl4g872isjkx73c36ac6ik5c91kxl-nezha-agent-2.5.0 \
  /nix/store/0k1prfnwalyfiyijijx8wlzck2cs4y3n-nezha-theme-admin-2.7.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- nezha-theme-admin
- nezha-agent
- nezha

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- nezha
- nezha-agent
- nezha-theme-admin
