From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha: 2.7.0 -> 2.8.2; nezha-agent: 2.4.0 -> 2.5.0; nezha-theme-admin: 2.6.1 -> 2.7.1
Date: Sat, 28 Nov 2026 07:39:05 +0000
Message-ID: <594464.c7236076437@nixpkgs.nixlore.dev>
In-Reply-To: <594464@nixpkgs.nixlore.dev>
References: <594464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594464#issuecomment-7236076437
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594464`
Commit: [`8167086ccd899c4a39f0098892a4ff910789e9a5`](https://github.com/NixOS/nixpkgs/commit/8167086ccd899c4a39f0098892a4ff910789e9a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8167086ccd899c4a39f0098892a4ff910789e9a5..pull/594464/head))
Merge: [`4e63f83f0fffe61b691dabd53e708552008757d0`](https://github.com/NixOS/nixpkgs/commit/4e63f83f0fffe61b691dabd53e708552008757d0)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46120015255/attempts/2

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
  /nix/store/0k1prfnwalyfiyijijx8wlzck2cs4y3n-nezha-theme-admin-2.7.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha
- nezha-theme-admin

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- nezha-agent
:white_check_mark: 2 packages built:

- nezha
- nezha-theme-admin
