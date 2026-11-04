From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-alertmanager: 0.33.1 -> 0.34.2
Date: Wed, 04 Nov 2026 08:10:40 +0000
Message-ID: <582514.c6625944248@nixpkgs.nixlore.dev>
In-Reply-To: <582514@nixpkgs.nixlore.dev>
References: <582514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582514#issuecomment-6625944248
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582514`
Commit: [`9b01695e1de8fbe10ba736400b48e9d481316432`](https://github.com/NixOS/nixpkgs/commit/9b01695e1de8fbe10ba736400b48e9d481316432) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b01695e1de8fbe10ba736400b48e9d481316432..pull/582514/head))
Merge: [`859f05da6876a0d5aaa3103439032767dc112fbb`](https://github.com/NixOS/nixpkgs/commit/859f05da6876a0d5aaa3103439032767dc112fbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796474572/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wh507v43pb7hxx6wfsa84wqn1vqif33d-alertmanager-0.34.2 \
  /nix/store/mf4ax3x6iyd1fq6apb5bwfx4icakk64j-prometheus-xmpp-alerts-0.6.0 \
  /nix/store/vkyw3lwrjw17wi8gkk2sj6hz3ik40j6k-prometheus-xmpp-alerts-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rc6byca3fqfi97w7b0kw6kz0kd6pwsw0-prometheus-xmpp-alerts-0.6.0 \
  /nix/store/ad5lq4irkbf1mryangsxb7h4qg5f5ki2-alertmanager-0.34.2 \
  /nix/store/d5y8n21g8bbp2m34dkqfgic393c6f62i-prometheus-xmpp-alerts-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sq8jrsvmmg2b4i4h07an5ysx39a6d327-prometheus-xmpp-alerts-0.6.0-dist \
  /nix/store/bqzf034fabnsf1a81nnypp0hi3pfpwn8-alertmanager-0.34.2 \
  /nix/store/d169q7yb0894n8cwnavcpg6cpi0jdpqh-prometheus-xmpp-alerts-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts
