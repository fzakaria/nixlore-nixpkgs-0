From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.30.1 -> 0.31.0
Date: Fri, 30 Oct 2026 11:51:41 +0000
Message-ID: <578959.c6521985859@nixpkgs.nixlore.dev>
In-Reply-To: <578959@nixpkgs.nixlore.dev>
References: <578959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578959#issuecomment-6521985859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578959`
Commit: [`9ee1e5a490ea8532d23cf47566603585060bb6bd`](https://github.com/NixOS/nixpkgs/commit/9ee1e5a490ea8532d23cf47566603585060bb6bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ee1e5a490ea8532d23cf47566603585060bb6bd..pull/578959/head))
Merge: [`5b23313eb70947d82b8f6c5a164ed685ee27d4bd`](https://github.com/NixOS/nixpkgs/commit/5b23313eb70947d82b8f6c5a164ed685ee27d4bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41049765561/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mza7fr5jkcx646db16p6mpxi5y2hbdd7-snmp_exporter-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpcs4i4nmmpwgxx58pwpa2ww5wd87fkn-snmp_exporter-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn9ihg5sp3n9r3cb809ksy4lc2a677py-snmp_exporter-0.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-snmp-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-snmp-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-snmp-exporter
