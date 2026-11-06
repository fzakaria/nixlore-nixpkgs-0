From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-json: 1.9.3 -> 1.9.19
Date: Fri, 06 Nov 2026 09:11:58 +0000
Message-ID: <552088.c6681370973@nixpkgs.nixlore.dev>
In-Reply-To: <552088@nixpkgs.nixlore.dev>
References: <552088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552088#issuecomment-6681370973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 552088`
Commit: [`054012f636c3c79d7f63618d66a5b88f059da144`](https://github.com/NixOS/nixpkgs/commit/054012f636c3c79d7f63618d66a5b88f059da144) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/054012f636c3c79d7f63618d66a5b88f059da144..pull/552088/head))
Merge: [`64143f50479e1ab1336e906a54c6673cc36c694d`](https://github.com/NixOS/nixpkgs/commit/64143f50479e1ab1336e906a54c6673cc36c694d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42181053465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8agh8biqj08qwxk131yjgbkkr9q7lyi-coc-json-1.9.19 \
  /nix/store/68w254jf23jvi3wpymc4lifq02s5lwk0-vimplugin-coc-json-1.9.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7fczczvd97s9qf2qhfzb76yfs11mm8l-coc-json-1.9.19 \
  /nix/store/w6nigscnkqfgymdf7awbzgl521w04rag-vimplugin-coc-json-1.9.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8hhl3g792mfd5g7qzq09lrvhb2d4ffm-coc-json-1.9.19 \
  /nix/store/dk4bpgr5achgh79mppy0a15mk0f5ga7g-vimplugin-coc-json-1.9.19
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json
