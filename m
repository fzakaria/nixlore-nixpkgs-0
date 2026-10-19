From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.50.0 -> 0.51.0
Date: Mon, 19 Oct 2026 10:35:24 +0000
Message-ID: <575816.c6265236375@nixpkgs.nixlore.dev>
In-Reply-To: <575816@nixpkgs.nixlore.dev>
References: <575816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575816#issuecomment-6265236375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575816`
Commit: [`52389a588a3e3ee3f67127e9196b1f5e5be36f98`](https://github.com/NixOS/nixpkgs/commit/52389a588a3e3ee3f67127e9196b1f5e5be36f98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52389a588a3e3ee3f67127e9196b1f5e5be36f98..pull/575816/head))
Merge: [`2fffb9d52b448847ccc16d94b9b8073af59f347e`](https://github.com/NixOS/nixpkgs/commit/2fffb9d52b448847ccc16d94b9b8073af59f347e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39234617280/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95alrca1dmgkj5x1zsq5jwpqn72vbgs2-python3.14-ast-grep-cli-0.51.0 \
  /nix/store/myv5xbl1v7gg8116kbcl1dcvn9j5i1d5-python3.13-ast-grep-py-0.51.0 \
  /nix/store/nlw8yq4hkik9nkp32f72zic7f7mmn5ww-python3.14-ast-grep-py-0.51.0 \
  /nix/store/1xgyfd6npfdwjs0l7k3ql52bk3nk56q9-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/aik8wpfpb5c22qg50c99c0bpv3rj4fs5-serpl-0.3.10 \
  /nix/store/qsv7xmqw372fw83d5k4mjlzv03g64l0f-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/liq5xqjz7xi2llqbbwgnrv45pd8fnhsm-python3.13-ast-grep-py-0.51.0-dist \
  /nix/store/2g2h6fc188k5s4llnh1x4vbb5bi2h7va-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/lma2ghljrwmb7hbssz5mh5xf0cgcfsw9-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/6f1546zvv8ba0mq7mvv40cwzwlj0xlwv-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/gzj3vqi9kg7sqdwaw1w5ybprxxb1xx7x-ast-grep-0.51.0 \
  /nix/store/k4ijhjkjwwhhz8bkbdx3k5v0cwmr4mbz-python3.14-ast-grep-py-0.51.0-dist \
  /nix/store/pycp0qk6yhcpg036m1cbwg18qc5xhfrd-python3.14-ast-grep-cli-0.51.0-dist \
  /nix/store/8p82i5iyjvws3fpqljyzwfv0ma76brws-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/fm82zjajal2dfgcx70nwc59gf1ng7vf9-python3.13-ast-grep-cli-0.51.0 \
  /nix/store/3pv5rlpr8brw19cifaq7z3vsma8j8hgd-python3.13-ast-grep-cli-0.51.0-dist \
  /nix/store/g7dx19p71vrvb462shabl041m3prhs9k-lua5.4-grug-far.nvim-1.6.78-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki9gxwfvl0l3f541vypf2pm6gp8x0m70-python3.14-ast-grep-py-0.51.0 \
  /nix/store/kc7jp2n4sm5qfa1m2jra72qh118g0qhd-serpl-0.3.10 \
  /nix/store/mqryxx6agrchg932ndfl6y25x5y6m2dq-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/hwgfn375zn7jvibayaqad2rvigb2gnly-python3.14-ast-grep-cli-0.51.0-dist \
  /nix/store/l382g9p2iinsh3m2kjj85bai9xgab2qc-python3.14-ast-grep-cli-0.51.0 \
  /nix/store/5v2px7cn5cifaqp738048l1w6ksdagz7-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/iyyhlghkg00dp9qprzcqlkxsrya3c8a5-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/v4yb91baa0zdlqc8j66z2vhrrsmxbcgz-python3.13-ast-grep-py-0.51.0 \
  /nix/store/5fxxm8kq4cs4cfspzim5mv400jp74wqb-python3.13-ast-grep-cli-0.51.0-dist \
  /nix/store/msn06l21y65nnwm39nqw3cmj03q768pn-python3.14-ast-grep-py-0.51.0-dist \
  /nix/store/6iwi1yb9s6fzgsjwcj143wx7vcq4nijb-python3.13-ast-grep-py-0.51.0-dist \
  /nix/store/xib37k09zgdhspmivh3fv7xzlfmmwml1-ast-grep-0.51.0 \
  /nix/store/1dfrb14ay1vma9anp3dcj2hv8003055w-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/f85890909cw5wcwh5v4iv3q8nqvnkdfm-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/bnk5aa84xcrc4hzq9qcyh7djdrmip4jk-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/bd308b2gfbxcc41l2cxhikd09pc6av9k-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/ik31gxhvzzxk2b8q1pca9crzq0a9fyv8-python3.13-ast-grep-cli-0.51.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgphmjcbzmbn17683k6bqm7rhnp9isbm-ast-grep-0.51.0 \
  /nix/store/7v7yg6aimkj76r90q8823wi08zvq9rv8-python3.13-ast-grep-py-0.51.0-dist \
  /nix/store/0rgfajn5fs6c5p733k3y3xmipdhgkys0-python3.14-ast-grep-cli-0.51.0 \
  /nix/store/6sf8v78yqjr8v7l0qbpk2cpr5gin3f68-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/f5a7r5bmaykmk6l2ha2i8d6bc2r4vma6-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/kl7qvmnm5ir8lfdj4v1bzjn6f5n0dc6f-python3.14-ast-grep-py-0.51.0-dist \
  /nix/store/5mfhpg0dnc9ghwjzr69ssgx8hc9z3lzz-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/hyqbl0xf4nh35jh5yb486rwgyya1ic09-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/9qsb7h0bldwlgwqg2zj7dnfv2xfyvv0r-python3.13-ast-grep-cli-0.51.0 \
  /nix/store/cnkkla9436iagdjw39pp11k8i1f8y3ly-python3.14-ast-grep-cli-0.51.0-dist \
  /nix/store/2fncajisb468idmj7cydg4vqiy916j7f-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/5srna96i6qc8w93fcbwnpcxjsfyq3x5w-python3.13-ast-grep-py-0.51.0 \
  /nix/store/5wxsqv1n310pd26kb8nydznhlg4s7j7l-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/sz81fp0gcqls015gbhnwgpdcvfpizsvx-python3.14-ast-grep-py-0.51.0 \
  /nix/store/gm2xlbs21l2xb3hcq3m01d03v2aj748k-python3.13-ast-grep-cli-0.51.0-dist \
  /nix/store/8fcxlngbd545lwpmd98vln54n9lqqnvc-serpl-0.3.10 \
  /nix/store/ndgjkvl1gd8ldzhqpl5nw3l59h0bb2nz-luajit2.1-grug-far.nvim-1.6.78-1
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- ast-grep
- lua52Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- lua53Packages.grug-far-nvim
- lua51Packages.grug-far-nvim
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- ast-grep
- lua52Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- lua53Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- lua51Packages.grug-far-nvim
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- ast-grep
- lua51Packages.grug-far-nvim
- lua52Packages.grug-far-nvim
- lua53Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
