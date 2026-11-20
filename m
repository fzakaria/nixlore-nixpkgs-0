From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.61.0 -> 0.61.1
Date: Fri, 20 Nov 2026 23:02:36 +0000
Message-ID: <590273.c7052741306@nixpkgs.nixlore.dev>
In-Reply-To: <590273@nixpkgs.nixlore.dev>
References: <590273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590273#issuecomment-7052741306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590273`
Commit: [`7335f804c98446197ed5a5a4e6b8b554b5757733`](https://github.com/NixOS/nixpkgs/commit/7335f804c98446197ed5a5a4e6b8b554b5757733) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7335f804c98446197ed5a5a4e6b8b554b5757733..pull/590273/head))
Merge: [`e18cf75b161afe3aacb1b7efc9af35ec0adc4b30`](https://github.com/NixOS/nixpkgs/commit/e18cf75b161afe3aacb1b7efc9af35ec0adc4b30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44832065196/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92cxlw7qc13rf24gpbk8gb2bqxq6n30y-relay-0.61.1 \
  /nix/store/ym90kjnfcgwgyadw6hgk32pwnc36drb4-relay-0.61.1 \
  /nix/store/wjl6m5ih0m2nqiiia5xg6pmfhx5inkib-relay-0.61.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r38hya0rjclzypzsq9dl7n2nnvm0qj0q-relay-0.61.1 \
  /nix/store/qrnsddhy19l5s82y7kihf8db3k7i3ph3-relay-0.61.1 \
  /nix/store/ihc5l6wnx54k0qia9a5p78nwi5dwdbfz-relay-0.61.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jis6f63284l300yvnkg2j43b3q7hzv7-relay-0.61.1 \
  /nix/store/whdm6fr4iqfd4ya15a70jlf756iv01y8-relay-0.61.1 \
  /nix/store/15hwwr47bih7agsic136b1g7xahh1kqy-relay-0.61.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- php83Extensions.relay

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- php84Extensions.relay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
