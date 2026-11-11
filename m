From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-xmpp-alerts: 0.6.0 -> 0.7.0
Date: Wed, 11 Nov 2026 14:31:10 +0000
Message-ID: <584545.c6798567100@nixpkgs.nixlore.dev>
In-Reply-To: <584545@nixpkgs.nixlore.dev>
References: <584545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584545#issuecomment-6798567100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584545`
Commit: [`bd604897f7c554856931f3a4f6ffb45074b883a5`](https://github.com/NixOS/nixpkgs/commit/bd604897f7c554856931f3a4f6ffb45074b883a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd604897f7c554856931f3a4f6ffb45074b883a5..pull/584545/head))
Merge: [`2e9458d4969f7ae6bcd8ba5f9f96e8fb41a71666`](https://github.com/NixOS/nixpkgs/commit/2e9458d4969f7ae6bcd8ba5f9f96e8fb41a71666)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43037959251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/az9zwq4lrhjimfssrys9ch6jrnzadvkx-prometheus-xmpp-alerts-0.7.0 \
  /nix/store/nwm5zz5xfi128bw4k7zc4p36fr4n5q8j-prometheus-xmpp-alerts-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybmvq0gqzd5iac3db3922aa9r7rnaa10-prometheus-xmpp-alerts-0.7.0 \
  /nix/store/0anadj76wybvvxg97l8pwzg9i1grj4bd-prometheus-xmpp-alerts-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gkgfjk2wbxgdlmcl6npnv624f84y527-prometheus-xmpp-alerts-0.7.0-dist \
  /nix/store/b3zwald898642xgcfihi23dg3asyyrhn-prometheus-xmpp-alerts-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-xmpp-alerts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-xmpp-alerts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-xmpp-alerts
