From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.9 -> 1.2026.10
Date: Wed, 18 Nov 2026 21:34:45 +0000
Message-ID: <589549.c6992297604@nixpkgs.nixlore.dev>
In-Reply-To: <589549@nixpkgs.nixlore.dev>
References: <589549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589549#issuecomment-6992297604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589549`
Commit: [`3bb84da1bbe5c9c1c510ae83391861596a68e87c`](https://github.com/NixOS/nixpkgs/commit/3bb84da1bbe5c9c1c510ae83391861596a68e87c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bb84da1bbe5c9c1c510ae83391861596a68e87c..pull/589549/head))
Merge: [`81a6dc009dc9ce86c0a245c133a517e2411cd133`](https://github.com/NixOS/nixpkgs/commit/81a6dc009dc9ce86c0a245c133a517e2411cd133)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44401716354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/109rxz4pgjrrpf584v320q4a0g2f3cq5-python3.14-sphinxcontrib-plantuml-0.31 \
  /nix/store/n955awz1aijamf19ngds5n123agcb2vk-autosuspend-11.3.0 \
  /nix/store/n4wh6vv8n9b88y9rh99c77waapnnjf9g-python3.13-sphinxcontrib-plantuml-0.31 \
  /nix/store/81h58q8mbb3pglq439cnqafh02k4qxjq-python3.13-plantuml-markdown-3.11.2-dist \
  /nix/store/hkmhbcjgy61k82vz3v7c5ppb1f7zl1sq-python3.13-sphinxcontrib-plantuml-0.31-dist \
  /nix/store/nfbhsray6gqscd7pdbbsfia9mh0vviif-python3.14-mkdocs-build-plantuml-2.1.0 \
  /nix/store/ghwmrxqyk0ddsr60s7zdfa023a3sjwig-plantuml-c4-2.10.0 \
  /nix/store/xql5r20caddfd7rffvdqdgw6hr4jg01z-autosuspend-11.3.0-doc \
  /nix/store/q7jxc7xql069gvm9994l37c890fqj4nj-python3.13-plantuml-markdown-3.11.2 \
  /nix/store/zlqm90xkrcbb6q1vzw1h48yq78fwz61f-autosuspend-11.3.0-man \
  /nix/store/pm45mi1nzm4z3drd742sqyd18s6yx0nx-vscode-extension-jebbs-plantuml-2.18.1 \
  /nix/store/nim2k7yw5r1k82javx5cn8c21vc2fav1-autosuspend-11.3.0-dist \
  /nix/store/g03lwv3kwi8i4wh440s4bksf75s4yh61-python3.13-mkdocs-build-plantuml-2.1.0-dist \
  /nix/store/dj82aw7dk1s2r87g9fhdp403hhfx94jc-python3.13-mkdocs-build-plantuml-2.1.0 \
  /nix/store/bs1i2h1s3rxmxg7vbgiq0yllkqg4cmic-plantuml-1.2026.10 \
  /nix/store/yzdg5gmzz0sawjkc97q1q583w40b05hb-python3.14-plantuml-markdown-3.11.2-dist \
  /nix/store/bfpg8qwfqklfm5gvzqlxy0gpazv8qfra-python3.14-plantuml-markdown-3.11.2 \
  /nix/store/cgazb7ihg4lc96i7wx24fjv4x7i8ny65-python3.14-sphinxcontrib-plantuml-0.31-dist \
  /nix/store/pwgf1gb5nq1yy26rqapbh4f7iaa5204g-python3.14-mkdocs-build-plantuml-2.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gawkq7ywl0nrmkpddxhszjzp1bh6sl9j-plantuml-c4-2.10.0 \
  /nix/store/nmm077380rds7kljn7si5lj6acc08h83-python3.14-mkdocs-build-plantuml-2.1.0-dist \
  /nix/store/fnqxhaakky4hmmpym735rajcknvfyphy-python3.13-sphinxcontrib-plantuml-0.31-dist \
  /nix/store/79yjcqblf1y1j5wa30m4vbpj3yq1i3wm-autosuspend-11.3.0-doc \
  /nix/store/sfnxcn2jyk0difzsxqxjv578nsm66p24-python3.14-sphinxcontrib-plantuml-0.31 \
  /nix/store/0l6yl6j4lq48grychy6k21fz9f0w090k-python3.14-mkdocs-build-plantuml-2.1.0 \
  /nix/store/6pw770ybmspzdw96n7lzxyilvhzv9rar-python3.13-plantuml-markdown-3.11.2-dist \
  /nix/store/hdk57ljl8fjpavmlc3avxrv9mr7p3pas-autosuspend-11.3.0-dist \
  /nix/store/hbd3xgfivsp6igl7m3ywqqkin8w8z9l7-python3.14-plantuml-markdown-3.11.2-dist \
  /nix/store/4h1ssiwndzszrwm0gagiisawf26wkhcm-python3.14-plantuml-markdown-3.11.2 \
  /nix/store/04gpfrx40v75jzzz6lfwrqnj18nh8w22-autosuspend-11.3.0-man \
  /nix/store/2r9czlrmcsksrxnd63paavaqp45xvqy7-python3.13-mkdocs-build-plantuml-2.1.0-dist \
  /nix/store/hiprib6aln8hx6dj4hhkxm13wqf2lp7a-autosuspend-11.3.0 \
  /nix/store/rbj9w3snlvmcbxxjbwj5dqfwb7xjzkbi-python3.13-plantuml-markdown-3.11.2 \
  /nix/store/viwa9jlrpyxndaz78a5pqvyxi96jcxk6-python3.13-sphinxcontrib-plantuml-0.31 \
  /nix/store/8b2pi4b9n77wyq0rsz1d7llvqa16kdan-plantuml-1.2026.10 \
  /nix/store/icaaranl3kd2ix51ks7lwjpsgjvmh8b5-vscode-extension-jebbs-plantuml-2.18.1 \
  /nix/store/r93hzvvj0hkqyagnlzlcj3j2pzhi8935-python3.14-sphinxcontrib-plantuml-0.31-dist \
  /nix/store/35jz5pjzabq2fdvd4z4lynsam9x396l7-python3.13-mkdocs-build-plantuml-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- plantuml
- plantuml-c4
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
- python313Packages.mkdocs-build-plantuml-plugin
- autosuspend

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- plantuml
- plantuml-c4
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
- python313Packages.mkdocs-build-plantuml-plugin
- autosuspend

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml-plugin
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
