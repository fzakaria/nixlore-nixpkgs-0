From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.upnext: 1.3.4 -> 1.3.7
Date: Fri, 20 Nov 2026 20:54:28 +0000
Message-ID: <590816.c7050381336@nixpkgs.nixlore.dev>
In-Reply-To: <590816@nixpkgs.nixlore.dev>
References: <590816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590816#issuecomment-7050381336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590816`
Commit: [`8bafc0b678c447df5497d112d7364f93019a46ba`](https://github.com/NixOS/nixpkgs/commit/8bafc0b678c447df5497d112d7364f93019a46ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bafc0b678c447df5497d112d7364f93019a46ba..pull/590816/head))
Merge: [`49b14a57f66300258ce27ab87904d2946c45776c`](https://github.com/NixOS/nixpkgs/commit/49b14a57f66300258ce27ab87904d2946c45776c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814477159/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyrfxsd8wrpb2dn4li8gc8p0gk9mgmw8-kodi-upnext-1.3.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9n2jpylgx70x13r67rdf04zl6a7wmr13-kodi-upnext-1.3.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pr649i8z0a01i865x30sqc8yvwijqjm-kodi-upnext-1.3.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.upnext

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.upnext

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kodiPackages.upnext
