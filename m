From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plantuml-markdown: 3.11.2 -> 3.11.6
Date: Thu, 22 Oct 2026 08:28:59 +0000
Message-ID: <568320.c6336327678@nixpkgs.nixlore.dev>
In-Reply-To: <568320@nixpkgs.nixlore.dev>
References: <568320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568320#issuecomment-6336327678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568320`
Commit: [`936863ee50caa6f00640731506e01f28f42d7378`](https://github.com/NixOS/nixpkgs/commit/936863ee50caa6f00640731506e01f28f42d7378) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/936863ee50caa6f00640731506e01f28f42d7378..pull/568320/head))
Merge: [`ea1adf1c649f242af338456817aefcca95b80447`](https://github.com/NixOS/nixpkgs/commit/ea1adf1c649f242af338456817aefcca95b80447)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39658962745/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrdfvv1byfmfgr8fz4in92fwn70zhibn-python3.14-plantuml-markdown-3.11.3 \
  /nix/store/202x9vlc9chvj0nb97f1phvygv8m7q6z-python3.13-plantuml-markdown-3.11.3 \
  /nix/store/9mwmgcf1642aj784vxvghvy83il9849a-python3.13-plantuml-markdown-3.11.3-dist \
  /nix/store/fv0wnm6cg3zl4qcfgasy869b7f0badd0-python3.14-plantuml-markdown-3.11.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4crwhq60gxpdx7c1m0v9r41rx216kl7-python3.13-plantuml-markdown-3.11.3 \
  /nix/store/1zbpigd875gyj4iz97nz8zr470rv1jnq-python3.13-plantuml-markdown-3.11.3-dist \
  /nix/store/iradpdc73shnj9zrlxsm7k6lngd2adwn-python3.14-plantuml-markdown-3.11.3-dist \
  /nix/store/fq06fclm3hnyaq851jy30zqv7i1m5w96-python3.14-plantuml-markdown-3.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibk11a4s7p77587sww0xw2nhj9f6cgy6-python3.14-plantuml-markdown-3.11.3 \
  /nix/store/g8g6dvm339nn8njj9wvpq46rhg2crig2-python3.13-plantuml-markdown-3.11.3 \
  /nix/store/5gpjkv730bb9fkg01nbpl4n0lfxm7gpg-python3.14-plantuml-markdown-3.11.3-dist \
  /nix/store/6zfkpn8h4qirl7xd7wqigmxgpa60kjp5-python3.13-plantuml-markdown-3.11.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.plantuml-markdown
- python313Packages.plantuml-markdown

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.plantuml-markdown
- python313Packages.plantuml-markdown

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.plantuml-markdown
- python314Packages.plantuml-markdown
