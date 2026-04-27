From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-zeek: 0.2.12 -> 0.2.13; zeekscript: 1.3.3 -> 1.3.4
Date: Mon, 27 Apr 2026 22:39:20 +0000
Message-ID: <514232.c4330978086@nixpkgs.nixlore.dev>
In-Reply-To: <514232@nixpkgs.nixlore.dev>
References: <514232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514232#issuecomment-4330978086
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514232`
Commit: [`241c1dc305545ff9df46252d494053e4e44e6fa7`](https://github.com/NixOS/nixpkgs/commit/241c1dc305545ff9df46252d494053e4e44e6fa7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/241c1dc305545ff9df46252d494053e4e44e6fa7..pull/514232/head))
Merge: [`e7400456bebc7878f1a1e0ee6d85fbc9c78ea4f4`](https://github.com/NixOS/nixpkgs/commit/e7400456bebc7878f1a1e0ee6d85fbc9c78ea4f4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25022952380

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ag1qfkdbri42afwj7jdcqvzds7gqzywi-harlequin-2.5.2 \
  /nix/store/r8q8zwswin3h7983qp0bgm7d68cbhn62-harlequin-2.5.2-dist \
  /nix/store/vwchpzrk7hlmfzcjsislj82yx32qp88a-jiratui-1.3.0 \
  /nix/store/qrawb15rvz5f37qqkg9y8hp818dyl8np-jiratui-1.3.0-dist \
  /nix/store/9bc9f0i04mzs1dxxnswyf1apfr95j316-posting-2.10.0 \
  /nix/store/ywdmyd8i66bw777m9zfj965jxf5jxgz7-posting-2.10.0-dist \
  /nix/store/2jam3rmkqgb7i0jqmsy882qc73ysnqhc-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/kibbp42f2d3qif52rl2fpbg2nfy5zc4p-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/ybd1f0jfl8iqgbwzranq02jvpx1z536l-python3.13-textual-textarea-0.17.2 \
  /nix/store/nly3cpq6irkghx5sk0igwwf70dbjb2rm-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/vf65sv5r6jhnkaib5lxrykzfhfs5rpws-python3.13-tree-sitter-zeek-0.2.13 \
  /nix/store/86a5jyvja7v5jhp8nvqp2f4h1gg2apcf-python3.13-tree-sitter-zeek-0.2.13-dist \
  /nix/store/m6amlriqyzk0ii7m3q5fd19d6z2fw3xq-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/zsm0bwzdmg7jin935zasrvcxykff3rd1-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/3khd6znfkmxgmq09nq0ips7208sagwfi-python3.14-textual-textarea-0.17.2 \
  /nix/store/1gqmkq4hqhfjfk17pfcdiig5vcyc3g5h-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/bzvzrsapxqjyi66h4694rggr2s2z42c9-python3.14-tree-sitter-zeek-0.2.13 \
  /nix/store/6mn823qsnzjinwcvajips5q40i0czv9j-python3.14-tree-sitter-zeek-0.2.13-dist \
  /nix/store/hrmg0lbxfhm00iqvixvgcwnvac2xmmma-sqlit-tui-1.3.1.1 \
  /nix/store/pjw54cm7vjgi0x68iqcrasn4n2nl7qac-sqlit-tui-1.3.1.1-dist \
  /nix/store/a53andvdy0l70cq4h09bwx145wivj1b9-zeekscript-1.3.4 \
  /nix/store/56xv3a6x1p6bpsnyi7vvpf7k6h72qw6n-zeekscript-1.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/az0901kmap375bd9kik1a7pbsnkmaq33-harlequin-2.5.2 \
  /nix/store/mv0y86hm5xhh7f6hx975311lxr3s83q1-harlequin-2.5.2-dist \
  /nix/store/2yds318bp63na4njd9j6lidgrspa9pn6-jiratui-1.3.0 \
  /nix/store/g8radx5290ya4wmj0dis3q2y3386hazz-jiratui-1.3.0-dist \
  /nix/store/csjicz63wki451g173dd2mvrwndyx2r8-posting-2.10.0 \
  /nix/store/n9mpqwa0p9yvaiyn802bdgv7wpbmsg10-posting-2.10.0-dist \
  /nix/store/xil7zl2vnzwi4c3qa7a8xchs8jpby0kf-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/4v9y7g1q763ssz13nmmkxlfwgwkdklg5-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/4v7230p295i5n5rwphwpjqb9kd71i3gp-python3.13-textual-textarea-0.17.2 \
  /nix/store/2jr5l16yvf6lwsadh1s8f0vb51rivpyg-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/jc94108w4irz07a9fri592nw7rrng7wa-python3.13-tree-sitter-zeek-0.2.13 \
  /nix/store/dmippq4qx55w88njpnj201981m56bk39-python3.13-tree-sitter-zeek-0.2.13-dist \
  /nix/store/46m7x0qphx1qinnzrmdqr19jrj4dnajs-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/5q50jp8fnnhyw7z4j15ni079lzblibhf-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/qaf1p96alg7ksqhxcfa4syl804ffj3gr-python3.14-textual-textarea-0.17.2 \
  /nix/store/l12manybmrz9ly8b2fz7nwcky9rw83v3-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/9431kvdkf83va9p9nvb6ry6mgrm7c1al-python3.14-tree-sitter-zeek-0.2.13 \
  /nix/store/qbb579vm9rfwaanzpah8f8yf5d96ac60-python3.14-tree-sitter-zeek-0.2.13-dist \
  /nix/store/n4hvw6v8iq53bla40x1136vgmf2wgwbd-sqlit-tui-1.3.1.1 \
  /nix/store/9xlyd2ghxvk0v2w2y6kwwr55sdhcfdvp-sqlit-tui-1.3.1.1-dist \
  /nix/store/ki2l6n7685simcdymz02517w5h0d0jmm-zeekscript-1.3.4 \
  /nix/store/7jwjnjz9s2m2q8i51ybibcfv1m2nadv5-zeekscript-1.3.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514232-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6cryxmkynmq31pf58hypvz9mvbh5ybhh-jiratui-1.3.0 \
  /nix/store/m2sq7pccdpbyx3nbpv8x23x0hkd5gnfj-jiratui-1.3.0-dist \
  /nix/store/q4s2wl7jslk07zcgw31r1raij5ifcd3y-posting-2.10.0 \
  /nix/store/yg924mlr20a535xv7ig3mll4qy7n7pxb-posting-2.10.0-dist \
  /nix/store/vpnnc09qcjhdvlwys73qs6q70bz7dfwj-python3.13-textual-textarea-0.17.2 \
  /nix/store/84h1qi2b7anky0c40s1d08dy6spfdk9c-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/5f2rsjl2z6a9ldyb5fazjwjmgz28njih-python3.13-tree-sitter-zeek-0.2.13 \
  /nix/store/y2950qrcsj2nxs2k8293cq0ky7h9ivmi-python3.13-tree-sitter-zeek-0.2.13-dist \
  /nix/store/dp27l7q87ppvp0z0sdpi8c3q8m9hvsqk-python3.14-textual-textarea-0.17.2 \
  /nix/store/cgcc46x63bi6wvf63l1x1kgw96hh09c7-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/a6ppgf6zcvi75zyd1di3nvv4q770y9aq-python3.14-tree-sitter-zeek-0.2.13 \
  /nix/store/a33mybdrcx8jqgiricz5pscrlhvziknb-python3.14-tree-sitter-zeek-0.2.13-dist \
  /nix/store/dj3xipbarsrwj2djm428glfn3cl1n3k7-zeekscript-1.3.4 \
  /nix/store/cj83kamxhffwyi3bb32ga07hilg1b074-zeekscript-1.3.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514232-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bfs3jbk2x6m65v3bv2bgza8hv2jziyrl-harlequin-2.5.2 \
  /nix/store/gkz9h78gx4rz077v2zynlcsqc45lrid5-harlequin-2.5.2-dist \
  /nix/store/lwaqsrw6z5wxjck9rzmgh6c2bj3xanbd-jiratui-1.3.0 \
  /nix/store/aia1460ix27d978hifaqp00945hd0c92-jiratui-1.3.0-dist \
  /nix/store/vi8zqfvka1sds4j6q8pa9sdzm38lxvqq-posting-2.10.0 \
  /nix/store/zi7j2dwzd535dh1bvf982ppp79bd2q40-posting-2.10.0-dist \
  /nix/store/bh04sbxmawad17bicpcdngqcd8cc9saz-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/a7c626x7prikjbnmvqq3bhwhzphgp0w7-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/4i6qyfbzwfkb3bgvd552vmhzz6aav0rc-python3.13-textual-textarea-0.17.2 \
  /nix/store/d6fzw1r3bpx99k5hk2ylmdnakziflf8z-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/00gvxl5cdpl2c84cidhn8sskavhs5dzl-python3.13-tree-sitter-zeek-0.2.13 \
  /nix/store/xi5m734g855a150b9jz3s8lx8acqvwx3-python3.13-tree-sitter-zeek-0.2.13-dist \
  /nix/store/8gh09l9qhr5pfrmqdhjidbhl0aba5smd-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/5pnzbyizmdi1xiva2f10mjdygrdlmc7d-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/kkrgfmcsdfn1cpn4g2r74jwblxjpcssk-python3.14-textual-textarea-0.17.2 \
  /nix/store/4j8bys37s83lmq22m89yf5pq5bq86kf0-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/z4yqqpks7c8w3rj5dq5mvv332p875c4x-python3.14-tree-sitter-zeek-0.2.13 \
  /nix/store/grgbjvnwl76waczmvc72nfwvmwkq1pf4-python3.14-tree-sitter-zeek-0.2.13-dist \
  /nix/store/vj0cqk61v2aa6bkiyq66wcgr448fc09z-sqlit-tui-1.3.1.1 \
  /nix/store/6hgai2yj370n7dgs68r0x47pqfisbcs2-sqlit-tui-1.3.1.1-dist \
  /nix/store/nc43qip67128nmli44ragd3sg7zr158w-zeekscript-1.3.4 \
  /nix/store/xfz1i3kh7ndyrzli10i85h5qcjk67dp9-zeekscript-1.3.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist
