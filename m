From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] tmux: 3.5a -> 3.6a
Date: Sun, 07 Dec 2025 15:20:22 +0000
Message-ID: <468699.c3622318376@nixpkgs.nixlore.dev>
In-Reply-To: <468699@nixpkgs.nixlore.dev>
References: <468699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468699#issuecomment-3622318376
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468699`
Commit: [`e919b88f51eecba78c9c3d7ee89138e0892058c9`](https://github.com/NixOS/nixpkgs/commit/e919b88f51eecba78c9c3d7ee89138e0892058c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e919b88f51eecba78c9c3d7ee89138e0892058c9..pull/468699/head))
Merge: [`2a4b588a1c172be079c6eff0bea51ac6cb10d229`](https://github.com/NixOS/nixpkgs/commit/2a4b588a1c172be079c6eff0bea51ac6cb10d229)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20006095823

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468699-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/702h2hgjqfgfn7317qbanyqqfla6g3jn-airgeddon-11.52 \
  /nix/store/9g8y8sfs8ch2x4g5w3yr0hqyvlk9pl33-arsenal-1.2.7 \
  /nix/store/pw5z9siz1gcx7la9c7qflqbzpjdma0id-arsenal-1.2.7-dist \
  /nix/store/ayv7rw8kczj4ig6mycb3smdja3xr1ckb-byobu-6.13 \
  /nix/store/xvszlnd384zsk0lib07zhqliqs1cb3l2-clerk-0-unstable-2024-02-20 \
  /nix/store/6b24d4r7wqhaslgwfjhfqr3mq4xs8v23-germinal-26 \
  /nix/store/a3i9aldf83dmrqb8a3s4nbcmfs2lz3vg-hollywood-1.22 \
  /nix/store/hs5dg1q8z9nq3sfk5m93igz648wflnz8-hostmux-1.4.1 \
  /nix/store/6vd3mdi0ykl4lvkg6022b405g8m5ara0-overmind-2.5.1 \
  /nix/store/9z42y0wjcn024p8mx2rlalmd4gm0q3zp-python3.12-libtmux-0.47.0 \
  /nix/store/zvyn7ab9y8mrjivdxi8ad3cxfl53wigj-python3.12-libtmux-0.47.0-dist \
  /nix/store/xzb80k657j460aj0lkrjgcy1z5csynvv-python3.12-presenterm-export-0.2.7 \
  /nix/store/436nxfrmnvgws10dkj26g2n34wffxrki-python3.12-presenterm-export-0.2.7-dist \
  /nix/store/j9j02av5vq9i6wzgzlqs12vl0pq03f0v-python3.13-libtmux-0.47.0 \
  /nix/store/mvbxs7li2lm3cjsl6wpj3q3z0hvrqsxn-python3.13-libtmux-0.47.0-dist \
  /nix/store/57sc5sy2l8fvvi6hscdx2ka81h65ylb8-python3.13-presenterm-export-0.2.7 \
  /nix/store/qhdhbmbya24spgf42hr9cya5mnbc1ivn-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/97bm0ryjm9bl36i0kihcrrdfjxcjqyyg-tmpi-0-unstable-2022-02-22 \
  /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15 \
  /nix/store/v8kr4i8c12fjrsgh1r7v52vcpyfqy160-tmux-3.6a \
  /nix/store/81yq86awik4q0zksl9gy21f2kcdh1ka0-tmux-3.6a-man \
  /nix/store/8m0k9b5rzfbxlckzdd3pdv0bqxzr8asd-tmuxplugin-lazy-restore-0.1.1 \
  /nix/store/5qg2vvxlpsz8afzkv65g54vd09ajw3lb-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/8nnw0l58z210q34ypfnqrz8q100354z1-tmuxp-1.56.0 \
  /nix/store/g7xn189m2z1x6cjzaivfrsqm08bsh1s8-tmuxp-1.56.0-dist \
  /nix/store/jfy7fjb9wmgwnx2lcrsh7qjx0f6fwqi3-wemux-unstable-2021-04-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468699-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ddlc9g02izpxz3pf3jlmf4ibfjxvwnai-airgeddon-11.52 \
  /nix/store/v5bax23yqzccjfij0b1pnkw3ssnbvv1m-arsenal-1.2.7 \
  /nix/store/xhjwyfdlbmjpgwj9sagjxnfr5pz9lqb9-arsenal-1.2.7-dist \
  /nix/store/13w75pn8i0zfxnhpcfhwajrapi0j3q2i-byobu-6.13 \
  /nix/store/901x3n0w8bjbiqza53yl8ii0y5r08im0-clerk-0-unstable-2024-02-20 \
  /nix/store/qsrpl1dmfzy793f8d5hhiiw474mshyz7-germinal-26 \
  /nix/store/gs0wns9z2xj8zf6rdlvpfa1r6wgda0r2-hollywood-1.22 \
  /nix/store/c8hpqrvs5nv1n17l6csrqa09258abgcl-hostmux-1.4.1 \
  /nix/store/h0k17y2am334x4d6drbxw38vy6a4nndf-overmind-2.5.1 \
  /nix/store/vwhjrr6nbn5amax974qp4q0bp7jq4n93-python3.12-libtmux-0.47.0 \
  /nix/store/gr03d4xhadry0im01y4j04fd1qxz1m7f-python3.12-libtmux-0.47.0-dist \
  /nix/store/sdsd134f4dv6hyf8qn1lxrpjx0ny5igf-python3.12-presenterm-export-0.2.7 \
  /nix/store/m0wir93a2d9sy048qfvxp78p0j0j792x-python3.12-presenterm-export-0.2.7-dist \
  /nix/store/w2pwlpqz6bx4vwrc03h825z25n4v4nxq-python3.13-libtmux-0.47.0 \
  /nix/store/akpxm5siwys11hfmag98l262k97ml0gf-python3.13-libtmux-0.47.0-dist \
  /nix/store/fhng8fz4aigk0hgn253cxkgfccz3vc8j-python3.13-presenterm-export-0.2.7 \
  /nix/store/8zxn09qc8q3xcr5w3bsbmjz9s6d0rhab-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/12i9f7s51sm5xr1bvnrnbyiqr8nbz3ch-tmpi-0-unstable-2022-02-22 \
  /nix/store/ya65ig7gwx6pjxypsvj2h2wdd4hbklzw-tmux-3.6a \
  /nix/store/242v2balxq747wpdw5x3lzvwizbsq6yd-tmux-cssh-unstable-2015-10-15 \
  /nix/store/n0ypvdi92vkgs7ndjcaz9y75y5js3k2b-tmux-3.6a-man \
  /nix/store/lqf8rn5ar63b34n2gbb0in4lw6fpfsh9-tmuxplugin-lazy-restore-0.1.1 \
  /nix/store/q03r37ziq49q7rrli1r7kyr46225nff7-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/84k9brxw87qinhvaszgf0rysyhggdi65-tmuxp-1.56.0 \
  /nix/store/99j8xrb2gn5pjksj738na8g0qp5vbrlw-tmuxp-1.56.0-dist \
  /nix/store/w9rm2jdmrkgsmjpx8dhnpkn1mgbzjyyc-wemux-unstable-2021-04-16
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468699-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y995q4qpqc1gqza5gx7giwdrnmnnysac-arsenal-1.2.7 \
  /nix/store/s6r1mll8a652vk9m71hmdy03y2df5fv6-arsenal-1.2.7-dist \
  /nix/store/pvidpii87s3gxi89xsdj3fyf1v1fvgq1-byobu-6.13 \
  /nix/store/vr1aggwnqqkmd8j5yrcdx758gwc768y6-germinal-26 \
  /nix/store/rkaraabkbmai1q2cpvlanqipib4whnny-hostmux-1.4.1 \
  /nix/store/yqiz4yl058fgzdgjc7a0fyxmfw3m9mbk-overmind-2.5.1 \
  /nix/store/f11xj1pa5kkrjni479bh2zvyxdm3qyv7-python3.13-libtmux-0.47.0 \
  /nix/store/ixpy3gdj2ynjmb8iqpvjwv1sw64cm309-python3.13-libtmux-0.47.0-dist \
  /nix/store/ab6ckllrdggdqi28fsc4g5kpf6rs1gfi-python3.13-presenterm-export-0.2.7 \
  /nix/store/xjg5vvq0xcvc1m4yd20dilcklkfbbcbl-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/z669jh3rfyg6612qf2paal8qbk9q7wcy-tmux-cssh-unstable-2015-10-15 \
  /nix/store/k64lf2hyfj4n27hsfanmlb7f379x64wa-tmux-3.6a \
  /nix/store/l36pkaz0ybslk4gsxnp03dwbqzb8rn5l-tmux-3.6a-man \
  /nix/store/ql6460ilk3ix8lp1wcv7bmmm9xjzilc5-tmuxp-1.56.0 \
  /nix/store/3d83px2drfkz7jv1qy8k26i9m648gbq1-tmuxp-1.56.0-dist \
  /nix/store/fd17b9ia7l3mz9mcay0vn0wrphla5pl6-tmuxplugin-lazy-restore-0.1.1 \
  /nix/store/nvnhnkv8k80hi34jpgk80gb295yy5v78-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/kllba6qdfjcpbrw10bsl0hl52cjsq12f-wemux-unstable-2021-04-16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468699-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rjajiba48f55nrd92b4x4nyiqvlqfn3f-byobu-6.13 \
  /nix/store/679b6gz3ag8ibmdz2w5bmpgq9fmfkn92-germinal-26 \
  /nix/store/z68lnkchl8q9y00av0na82b4ac5xqii6-hostmux-1.4.1 \
  /nix/store/r5p18c7yy41hpz8lyfrz9bh92d5j4fyi-overmind-2.5.1 \
  /nix/store/xj74klp080haf36immcrkdph6hbs4l91-tmux-3.6a \
  /nix/store/yg0wkb3wfkw0drsqaphi3apz3q8r8946-tmux-cssh-unstable-2015-10-15 \
  /nix/store/wnxckbrjc8flz8azvk5ip4ivf5p1mh6f-tmux-3.6a-man \
  /nix/store/hy0akp8j5i2qy9pkxzn5r5sx9q7yl3c9-tmuxplugin-lazy-restore-0.1.1 \
  /nix/store/4qjs3x26z1nc303hb96bdil6pqa70rvz-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/p5ql2kv1xbwpbhddxxcf1w8yl0lhiwxh-wemux-unstable-2021-04-16
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- wemux

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- wemux

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist

  :white_check_mark: 18 packages built:

- arsenal
- arsenal.dist
- byobu
- germinal
- hostmux
- overmind
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- wemux

---

Error logs: `x86_64-darwin`

python312Packages.libtmux
<pre>tests/test_server.py .............................                       [ 76%]
tests/test_session.py ..........................s.s......                [ 85%]
tests/test_tmuxobject.py .....                                           [ 86%]
tests/test_version.py .................                                  [ 90%]
tests/test_window.py ..........................s..s......                [100%]

=================================== FAILURES ===================================
____________________________ test_capture_pane_end _____________________________
tests/test_pane.py:151: in test_capture_pane_end
    assert pane_contents == &quot;$&quot;
E   AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
E
E     - $
        env        = &#x27;/nix/store/f8q9yh6ry4pz5z1hf8sw0ah3gznqs8sr-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane_end, Session($1 libtmux_9dl20h31)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_9dl20h31)
=========================== short test summary info ============================
FAILED tests/test_pane.py::test_capture_pane_end - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
= 1 failed, 390 passed, 6 skipped, 2 deselected, 2 rerun in 201.08s (0:03:21) ==</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmuxp
- tmuxp.dist

  :white_check_mark: 10 packages built:

- byobu
- germinal
- hostmux
- overmind
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- wemux

---

Error logs: `aarch64-darwin`

python312Packages.libtmux
<pre>        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_04gsmk2i)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_04gsmk2i)
________________ test_new_window_with_environment[environment0] ________________
tests/legacy_api/test_session.py:296: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
           ^^^^^^^^^^^^^^^^^^^^^^^
E   IndexError: list index out of range
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        environment = {&#x27;ENV_VAR&#x27;: &#x27;window&#x27;}
        k          = &#x27;ENV_VAR&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_bl_o1jpu)))
        session    = Session($1 libtmux_bl_o1jpu)
        v          = &#x27;window&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_bl_o1jpu))
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/legacy_api/test_session.py::test_new_window_with_environment[environment0] - IndexError: list index out of range
======= 2 failed, 389 passed, 6 skipped, 2 deselected, 7 rerun in 33.11s =======</pre>

python313Packages.libtmux
<pre>tests/test_server.py .............................                       [ 76%]
tests/test_session.py .........................R.s.s......               [ 85%]
tests/test_tmuxobject.py .....                                           [ 86%]
tests/test_version.py .................                                  [ 90%]
tests/test_window.py ..........................s..s......                [100%]

=================================== FAILURES ===================================
______________________________ test_capture_pane _______________________________
tests/legacy_api/test_pane.py:89: in test_capture_pane
    assert pane_contents == &quot;$&quot;
E   AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
E
E     - $
        env        = &#x27;/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_fzvypsl3)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_fzvypsl3)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
======= 1 failed, 390 passed, 6 skipped, 2 deselected, 5 rerun in 32.42s =======</pre>
