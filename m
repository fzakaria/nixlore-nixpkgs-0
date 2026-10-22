From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 12.1.13 -> 12.1.14
Date: Thu, 22 Oct 2026 05:55:23 +0000
Message-ID: <572658.c6333847721@nixpkgs.nixlore.dev>
In-Reply-To: <572658@nixpkgs.nixlore.dev>
References: <572658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572658#issuecomment-6333847721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572658`
Commit: [`e84af6ef53cbc73d8e4cc9c756f759b567b8303b`](https://github.com/NixOS/nixpkgs/commit/e84af6ef53cbc73d8e4cc9c756f759b567b8303b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e84af6ef53cbc73d8e4cc9c756f759b567b8303b..pull/572658/head))
Merge: [`f4bdf90bf95b638fb6a99031159c561e641c3e1a`](https://github.com/NixOS/nixpkgs/commit/f4bdf90bf95b638fb6a99031159c561e641c3e1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39455360184/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8cfh3s5mkcr197059kf77cr29hw69101-jetty-12.1.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jc3n4rb99ybhwpzp0m894w47vxh14xwd-jetty-12.1.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4jv8xcvlrmps83z3zlw8vgdj0mfx2r4-jetty-12.1.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jetty (jetty_12)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jetty (jetty_12)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jetty (jetty_12)
