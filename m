From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-systemverilog: 0.4.0 -> 0.5.0
Date: Thu, 22 Oct 2026 16:58:35 +0000
Message-ID: <563574.c6346405072@nixpkgs.nixlore.dev>
In-Reply-To: <563574@nixpkgs.nixlore.dev>
References: <563574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563574#issuecomment-6346405072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563574`
Commit: [`260bf7a9fe9516dffea41c1abda7e57c98afca64`](https://github.com/NixOS/nixpkgs/commit/260bf7a9fe9516dffea41c1abda7e57c98afca64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/260bf7a9fe9516dffea41c1abda7e57c98afca64..pull/563574/head))
Merge: [`88cf7669ef3a82c1eb5f7e70ef9ce5c8d922a680`](https://github.com/NixOS/nixpkgs/commit/88cf7669ef3a82c1eb5f7e70ef9ce5c8d922a680)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39813609344/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36572awbkwfps9n9fahqfvhkyixw32xp-python3.13-tree-sitter-systemverilog-0.4.1-dist \
  /nix/store/zb9nx2p6nwp1h32illadab7bfgka12pg-python3.14-tree-sitter-systemverilog-0.4.1 \
  /nix/store/bq9908v1d4n2mlnvkbm2pvb3xpyjzl62-python3.14-tree-sitter-systemverilog-0.4.1-dist \
  /nix/store/gin5ixrr0x3r5yac137ijywir7h6h7lb-tree-sitter-systemverilog-0.4.1 \
  /nix/store/qlclk28dmkid1xy12xllbvj8hd1c7br0-python3.13-tree-sitter-systemverilog-0.4.1 \
  /nix/store/f2salxkvb3rgqwh0m41fgdmxg4nj8r3h-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5fsb0apv9ga18hyfdi4asaj0jnpqdhb-tree-sitter-systemverilog-0.4.1 \
  /nix/store/469vbw99z1bhwxxh983y1za0c098s8bv-python3.14-tree-sitter-systemverilog-0.4.1-dist \
  /nix/store/9fgis9gs7nl59dh4va11hblcv0l5iv4i-python3.14-tree-sitter-systemverilog-0.4.1 \
  /nix/store/p8ydzh47yldsy5x366j3izxrfpgjm4f0-diffsitter-0.8.4 \
  /nix/store/9k7ba9plp0dwsnm9fr82a0lkszxbdcfp-python3.13-tree-sitter-systemverilog-0.4.1 \
  /nix/store/7lsrq8sc0ns3dh66p47syfzdcw5avkkh-python3.13-tree-sitter-systemverilog-0.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6qs0syiaw18jbyniscnd88ppzc0q977-python3.14-tree-sitter-systemverilog-0.4.1-dist \
  /nix/store/i6h77h3niivwj9d0s1l1rb3l1f2bh2c4-tree-sitter-systemverilog-0.4.1 \
  /nix/store/93l75pdnf5s861knszbq6767arb6xzyh-python3.14-tree-sitter-systemverilog-0.4.1 \
  /nix/store/z978x0knhhz54cikj2h2h64m97ihrmk6-diffsitter-0.8.4 \
  /nix/store/apw6x2m97484phm1jy5lfimlc0sn210n-python3.13-tree-sitter-systemverilog-0.4.1-dist \
  /nix/store/7hp0bgf6a660wd63byy2k6cpqapd3f8v-python3.13-tree-sitter-systemverilog-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-systemverilog
- python313Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python314Packages.tree-sitter-grammars.tree-sitter-systemverilog

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-systemverilog
- python313Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python314Packages.tree-sitter-grammars.tree-sitter-systemverilog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python314Packages.tree-sitter-grammars.tree-sitter-systemverilog
- tree-sitter-grammars.tree-sitter-systemverilog
