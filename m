From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.advent-of-code-data: 2.2.0 -> 2.2.1
Date: Mon, 30 Nov 2026 13:31:44 +0000
Message-ID: <595550.c7279974511@nixpkgs.nixlore.dev>
In-Reply-To: <595550@nixpkgs.nixlore.dev>
References: <595550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595550#issuecomment-7279974511
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595550`
Commit: [`dec51853d416cd63575c0feabe0604388e207039`](https://github.com/NixOS/nixpkgs/commit/dec51853d416cd63575c0feabe0604388e207039) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dec51853d416cd63575c0feabe0604388e207039..pull/595550/head))
Merge: [`0bd20249517b841376001201940a951e0c74fa27`](https://github.com/NixOS/nixpkgs/commit/0bd20249517b841376001201940a951e0c74fa27)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46427377221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85vikrks3crxx0a2vr6v023vhwjccdrk-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/3b6q5mfalq8kz7ifj54fq4hhv3kpi0k6-python3.13-advent-of-code-data-2.2.1 \
  /nix/store/wi67lly3qf1g6w85qn4ml45456c5v69r-python3.14-advent-of-code-data-2.2.1 \
  /nix/store/kgxcqynskkz2zfygy1lr56a3j476hh5y-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/071ki25migzrl6v8xw6mcx071rxw0zr7-python3.13-advent-of-code-data-2.2.1-dist \
  /nix/store/47kcdiahp2gx155g3z3c486f3l2fx0zy-python3.14-advent-of-code-data-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kaxqlrk4gpbpm49ij5jdl9m9l36fbdv-python3.13-advent-of-code-data-2.2.1-dist \
  /nix/store/fi6l96jznkc63a5qdd6w2fplph030h7k-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/h85lwgwqn9l9rz0hx0b0qymnp9d2012k-python3.14-advent-of-code-data-2.2.1 \
  /nix/store/bpxfgvzpb1kmfbiw0zjn2dlq6bkh96zc-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/86ar8bb0af5sfyvdr62xaw0sv7sqvgg3-python3.13-advent-of-code-data-2.2.1 \
  /nix/store/5brdz9n62f1p8a7xg8ch6s7wx7vppwjj-python3.14-advent-of-code-data-2.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l23a2ddl1bj1yplv0z03z7nv6qsa3q0i-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/pxdrv4dss0kmz39i93n7knckbjsj5brw-python3.14-advent-of-code-data-2.2.1-dist \
  /nix/store/mmd45ym9a6cnglk3g3fryb4djhsbsvsn-python3.14-advent-of-code-data-2.2.1 \
  /nix/store/x6lfphf3j2grx2s27snnlzq9a2s9rjmz-python3.14-advent-of-code-data-2.2.1 \
  /nix/store/9zyyl3304a5yzgh1n3pwly5nmrzjz7d1-python3.13-advent-of-code-data-2.2.1-dist \
  /nix/store/y4gqz70mcqsf6pjvdhmsray5jxjp6dwv-python3.13-advent-of-code-data-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.advent-of-code-data
- python313Packages.advent-of-code-data
- advent-of-code-data

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.advent-of-code-data
- python314Packages.advent-of-code-data
- advent-of-code-data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- advent-of-code-data
- python313Packages.advent-of-code-data
- python314Packages.advent-of-code-data
