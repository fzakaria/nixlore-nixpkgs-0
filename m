From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] hmcl: 3.17.2 -> 3.17.3
Date: Fri, 04 Dec 2026 00:19:14 +0000
Message-ID: <597270.c7396641135@nixpkgs.nixlore.dev>
In-Reply-To: <597270@nixpkgs.nixlore.dev>
References: <597270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597270#issuecomment-7396641135
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597270`
Commit: [`d59d1b130272f3a039b3c2e3de30de57da63e0f2`](https://github.com/NixOS/nixpkgs/commit/d59d1b130272f3a039b3c2e3de30de57da63e0f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d59d1b130272f3a039b3c2e3de30de57da63e0f2..pull/597270/head))
Merge: [`06b69a819aeeeae355351716fa396b3c0b457310`](https://github.com/NixOS/nixpkgs/commit/06b69a819aeeeae355351716fa396b3c0b457310)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47234446470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/7fgkijfkf2pxq121jigz8qflv6kvi4a3-hmcl-3.17.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/hvpmhp2kh73vsp1fm4l7h54z3v4h8iaa-hmcl-3.17.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/3yr4xdxwa8b2wi67mqlx8ksy9s1220x6-hmcl-3.17.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl
