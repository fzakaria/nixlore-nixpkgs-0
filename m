From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl-llvm-jit: 6.0.0 -> 6.1.0
Date: Sun, 29 Nov 2026 00:52:47 +0000
Message-ID: <594685.c7248414224@nixpkgs.nixlore.dev>
In-Reply-To: <594685@nixpkgs.nixlore.dev>
References: <594685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594685#issuecomment-7248414224
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594685`
Commit: [`731edd25b8ae092c6c345c7e392ae169cd4682d6`](https://github.com/NixOS/nixpkgs/commit/731edd25b8ae092c6c345c7e392ae169cd4682d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/731edd25b8ae092c6c345c7e392ae169cd4682d6..pull/594685/head))
Merge: [`f5ee709d10558746500c17cce6b06ed6b4262db4`](https://github.com/NixOS/nixpkgs/commit/f5ee709d10558746500c17cce6b06ed6b4262db4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46206749086/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/langa3cp39zzs4xjcn19pfczhblfz43d-python3.13-myhdl-0.11.52-dist \
  /nix/store/n3xkhqbgsd2aw6iwzmwb8l8dprs9q4mb-ghdl-mcode-6.1.0 \
  /nix/store/fzzpcgjznjrj4xy74dhw0vw2q6c3jgxy-python3.14-cocotb-2.1.0-dist \
  /nix/store/wzn6bd99l9br2777xdkqa842s0l5lmik-python3.13-cocotb-2.1.0-dist \
  /nix/store/25vpyi6xp75q74ca6a7kl5lhrf9zxwxf-yosys-ghdl-0-unstable-2025-05-23 \
  /nix/store/r27861dmqnzv4fi77yqsc8z7qdbzlcyr-python3.14-cocotb-2.1.0 \
  /nix/store/ckyjfsz9r6vw4ksyhx3plaprv17hdmhs-ghdl-llvm-jit-6.1.0 \
  /nix/store/7vcn8386mpz30infq2fssmba6jmy3sqs-python3.13-cocotb-2.1.0 \
  /nix/store/injwg1z8qj4bgiyzhw30638hfhwn10pm-python3.14-myhdl-0.11.52 \
  /nix/store/xjsimns4xswyg5vv9w6hj6y4f1d974px-python3.13-myhdl-0.11.52 \
  /nix/store/6cbmblc658akpb1lg8dpswbfln927fk5-python3.14-myhdl-0.11.52-dist \
  /nix/store/fzp4b4hbvmcwgp5i9vvwwka2i1z5mvki-ghdl-gcc-6.1.0 \
  /nix/store/j9af2lqsl5yzmlvbbxghgs54wrpkswg9-ghdl-llvm-6.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbkmaarp6b480mc012nyx0m3ih1kkaxh-python3.13-cocotb-2.1.0 \
  /nix/store/z6lgwcdr6qm5qw9kxw9s84jizw1zspqq-ghdl-gcc-6.1.0 \
  /nix/store/sdjm06a05h30h0c95x75hnag4szn7yq6-python3.14-myhdl-0.11.52-dist \
  /nix/store/5qz3xfib6yz6z1f2c8wxc1rfk89c5qil-python3.14-myhdl-0.11.52 \
  /nix/store/4mmnl8mp4y4djjrmvxcsyg221myfjjbb-ghdl-llvm-jit-6.1.0 \
  /nix/store/113fp2zrkygmq6kzx2kg4p4an4fvcdc0-python3.14-cocotb-2.1.0 \
  /nix/store/8v8jy5xsmrh9nm5chafvb6zxvz1h8l9l-python3.14-cocotb-2.1.0-dist \
  /nix/store/nqvjqz8qqb83bd5xsgbwlvx9f999as6y-python3.13-myhdl-0.11.52 \
  /nix/store/83mpn3v3x8ba5i7jkf44bqa8rlyjl7b5-python3.13-cocotb-2.1.0-dist \
  /nix/store/i4cp8l2msscm0w7ad4pxafp1by54rjgd-yosys-ghdl-0-unstable-2025-05-23 \
  /nix/store/ai4z2b90bhiiabk5n7fc3bba6yv4rf1b-ghdl-llvm-6.1.0 \
  /nix/store/89xifia8p2llv8z21l449b88ldipg74s-python3.13-myhdl-0.11.52-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lakppff6mg4pvdv0jaddk3k50y02qqvw-python3.14-myhdl-0.11.52 \
  /nix/store/2h15b23hds517pxxaif51rxdggx2s273-yosys-ghdl-0-unstable-2025-05-23 \
  /nix/store/j06lj5bgb3gi9c0nbjbp6vji9y1lgvyn-python3.13-myhdl-0.11.52-dist \
  /nix/store/2xqhc6q9yr6l335llypzwa39495ynjzn-python3.13-myhdl-0.11.52 \
  /nix/store/dz1n7hsw8z36mghx3xqbfphbrfvpxwc7-ghdl-llvm-jit-6.1.0 \
  /nix/store/gnbldf9rwy1i65ifr98b7wx8mz8jphs4-python3.14-myhdl-0.11.52-dist \
  /nix/store/45j5zffwzr7mpvpna0a9zg9sgq2xmd8q-ghdl-llvm-6.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- ghdl (ghdl-mcode)
- ghdl-llvm-jit
- ghdl-gcc
- ghdl-llvm
- python313Packages.myhdl
- python314Packages.myhdl
- python314Packages.cocotb
- python313Packages.cocotb
- yosys-ghdl

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- ghdl (ghdl-llvm-jit)
- ghdl-llvm
- ghdl-gcc
- python313Packages.myhdl
- python314Packages.myhdl
- python313Packages.cocotb
- python314Packages.cocotb
- yosys-ghdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- ghdl (ghdl-llvm-jit)
- ghdl-llvm
- python313Packages.myhdl
- python314Packages.myhdl
- yosys-ghdl
