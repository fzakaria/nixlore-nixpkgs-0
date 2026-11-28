From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyemoncms: 0.1.3 -> 0.1.4
Date: Sat, 28 Nov 2026 12:11:55 +0000
Message-ID: <594546.c7239060687@nixpkgs.nixlore.dev>
In-Reply-To: <594546@nixpkgs.nixlore.dev>
References: <594546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594546#issuecomment-7239060687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594546`
Commit: [`9bea3741c2ec54e73cbfe6f10a7b0b6473afb6e0`](https://github.com/NixOS/nixpkgs/commit/9bea3741c2ec54e73cbfe6f10a7b0b6473afb6e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bea3741c2ec54e73cbfe6f10a7b0b6473afb6e0..pull/594546/head))
Merge: [`5c6308de046797d9743bb204b56a6f1771d70ae9`](https://github.com/NixOS/nixpkgs/commit/5c6308de046797d9743bb204b56a6f1771d70ae9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143216364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxpgvph0hbybhw4jz4hqkfkpg4xj4bjv-homeassistant-test-emoncms_history-2026.11.3 \
  /nix/store/32qqr7066rmhxmwvfm958953d95hrsjj-homeassistant-test-emoncms-2026.11.3 \
  /nix/store/jk6dapcpmrd1ns2p586gyipyrh4fsnwz-python3.14-pyemoncms-0.1.4 \
  /nix/store/49bzn89chfmjpmfismwislmxm89c39dy-python3.13-pyemoncms-0.1.4-dist \
  /nix/store/dvcw1cjygz4jbcfys246949zqz5pwr3x-python3.13-pyemoncms-0.1.4 \
  /nix/store/62rfcmnvh3jbbmx1dw91dng739kadiyx-python3.14-pyemoncms-0.1.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kyvsdkrslb11d3y8nk0xqdzksgwwq0hn-python3.14-pyemoncms-0.1.4 \
  /nix/store/bbxrn64d1vhzskq7jkccd3d4w7kkwb7y-python3.13-pyemoncms-0.1.4-dist \
  /nix/store/n63qjiba2n0mi1ki8m30xdkx2wp370ph-homeassistant-test-emoncms-2026.11.3 \
  /nix/store/shdzba5gfifkv37anpvh4sk66f77jl0p-python3.13-pyemoncms-0.1.4 \
  /nix/store/6xd0vzlcdj8wv0x9c1nr2bbqib8hgzrj-homeassistant-test-emoncms_history-2026.11.3 \
  /nix/store/sls7pdgg163zvzi2kyp9qpgb9b7qz1as-python3.14-pyemoncms-0.1.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyemoncms
- python314Packages.pyemoncms
- tests.home-assistant-components.emoncms_history
- tests.home-assistant-components.emoncms

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.pyemoncms
- python313Packages.pyemoncms
- tests.home-assistant-components.emoncms
- tests.home-assistant-components.emoncms_history

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pyemoncms
- python314Packages.pyemoncms
