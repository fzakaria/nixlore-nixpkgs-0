From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-opensonic: 10.4.1 -> 11.0.0
Date: Mon, 30 Nov 2026 12:52:44 +0000
Message-ID: <595534.c7279047212@nixpkgs.nixlore.dev>
In-Reply-To: <595534@nixpkgs.nixlore.dev>
References: <595534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595534#issuecomment-7279047212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595534`
Commit: [`7faf6bad3900a668ea46e1e0746f41b4e4beaaa6`](https://github.com/NixOS/nixpkgs/commit/7faf6bad3900a668ea46e1e0746f41b4e4beaaa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7faf6bad3900a668ea46e1e0746f41b4e4beaaa6..pull/595534/head))
Merge: [`557177a47a6ca49a7de4a5d5cabb9b67228ca52b`](https://github.com/NixOS/nixpkgs/commit/557177a47a6ca49a7de4a5d5cabb9b67228ca52b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46420500780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7rbfxn8lpj6rbl3x3mgdhsygrn09xck-python3.13-py-opensonic-11.0.0 \
  /nix/store/7w8m5qxmp0lig7sp1wpbppf37mrlasy5-music-assistant-2.10.13 \
  /nix/store/h8ms723p1lbdnh1z0ysqz0jsnl7fhyjp-python3.14-py-opensonic-11.0.0-dist \
  /nix/store/lh3vinaj34jcajrl9khf6af7fq7s4hfk-python3.13-py-opensonic-11.0.0-dist \
  /nix/store/pf5xrzqh372bpw9xzl9n67nifiqm2j52-music-assistant-2.10.13-dist \
  /nix/store/16fvqm12yffgf786m6ilxlv056vwf8db-python3.14-py-opensonic-11.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv8wf26lir7ncca2b32n0qrd4dj72141-python3.13-py-opensonic-11.0.0 \
  /nix/store/cxgnllxh233yqy2cki51p8awrplaak4b-music-assistant-2.10.13-dist \
  /nix/store/axfqr0r6zddj7v5gbs31ll74s9j2kf3s-python3.14-py-opensonic-11.0.0 \
  /nix/store/f423xjhcp41rf52ss8dz6axdfi79f1i2-music-assistant-2.10.13 \
  /nix/store/mf645ykjk9wqdxf7f6hbs4cz8rvpg86f-python3.14-py-opensonic-11.0.0-dist \
  /nix/store/mjkjzfc8yi4iv1i8g60l57wcgdywlnd6-python3.13-py-opensonic-11.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfdd274n2cdiabpr5cqy23lzlnxci8sk-python3.14-py-opensonic-11.0.0 \
  /nix/store/rkw3jkw0zcl0j0kn9smdrkvjy8msilhj-python3.13-py-opensonic-11.0.0-dist \
  /nix/store/jpyc1wb93dlmvg4qpsyz75w0ayriqwpx-python3.14-py-opensonic-11.0.0-dist \
  /nix/store/5cfz6pjlr0nyj5178br6h1gayhnq0f72-python3.13-py-opensonic-11.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.py-opensonic
- python313Packages.py-opensonic
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.py-opensonic
- python314Packages.py-opensonic
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.py-opensonic
- python314Packages.py-opensonic
