From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: allow customizing Cargo features
Date: Mon, 07 Dec 2026 06:48:29 +0000
Message-ID: <598625.c7474246556@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625#issuecomment-7474246556
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207064829.nmxtHRsfdZpAoYMo4KZ4Wz2GIKe855SGjIrRhfci0Rw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598625 -p vector --extra-nixpkgs-config '{ packageOverrides = pkgs: { vector = pkgs.vector.override { withDefaultFeatures = false; features = [ "sources-journald" "transforms-remap" "sinks-vector" "tls-ring" ]; }; }; }'`
Commit: [`2d771633a7cf599ba9811fa12c89ec3b601eaa4d`](https://github.com/NixOS/nixpkgs/commit/2d771633a7cf599ba9811fa12c89ec3b601eaa4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d771633a7cf599ba9811fa12c89ec3b601eaa4d..pull/598625/head))
Merge: [`38db13fe7936fd5c38d0e5dc6bbd773677f824d2`](https://github.com/NixOS/nixpkgs/commit/38db13fe7936fd5c38d0e5dc6bbd773677f824d2)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47764125998/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/lk1xkrmalcqr3wxj14lgzljdhc3a6k8q-vector-0.63.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/j4sb18anlx2lkkwmfd8jvcdzamfad94s-vector-0.63.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/lfmddmyrr86d13cc6ff4fpx78bfymw0l-vector-0.63.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vector

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vector

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vector
