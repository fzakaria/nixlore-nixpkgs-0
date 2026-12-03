From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.10 -> 5.0.0
Date: Thu, 03 Dec 2026 11:05:40 +0000
Message-ID: <596904.c7376203747@nixpkgs.nixlore.dev>
In-Reply-To: <596904@nixpkgs.nixlore.dev>
References: <596904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596904#issuecomment-7376203747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596904`
Commit: [`369c0cb1cf71a922ed0289c650e034e50332bbf4`](https://github.com/NixOS/nixpkgs/commit/369c0cb1cf71a922ed0289c650e034e50332bbf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/369c0cb1cf71a922ed0289c650e034e50332bbf4..pull/596904/head))
Merge: [`8fd3a4cc6d990eb422a86ffb66e499216c3ba2c3`](https://github.com/NixOS/nixpkgs/commit/8fd3a4cc6d990eb422a86ffb66e499216c3ba2c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47086815133/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h33p14z0wxb51jjydyd1x7wzk4cbpm38-hfinger-0.2.2-dist \
  /nix/store/a7nsfxrb4yrmq3h17rp1931fvqzhb5l1-wireshark-cli-5.0.0-dev \
  /nix/store/cvkq44fjr0x2ig7hbq26n9y8vizl5wmd-hfinger-0.2.2 \
  /nix/store/f6xhbxgkdr9xpxqaqmic4mjf571vsv16-termshark-2.4.0 \
  /nix/store/m9yxkaly9zlc5nlrdzsyn92wmi6lla5i-wireshark-cli-5.0.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- python313Packages.dissect-cobaltstrike
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.dissect-cobaltstrike
- python314Packages.pyshark
- python314Packages.python-roborock
- wireshark

  :white_check_mark: 3 packages built:

- hfinger
- termshark
- tshark (wireshark-cli)
