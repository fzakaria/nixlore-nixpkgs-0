From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.irc: fix tests on python 3.14
Date: Mon, 25 May 2026 02:33:25 +0000
Message-ID: <523833.c4531077466@nixpkgs.nixlore.dev>
In-Reply-To: <523833@nixpkgs.nixlore.dev>
References: <523833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523833#issuecomment-4531077466
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523833`
Commit: [`5009939ae35e1e76be2f04d01e75a47d75c76e77`](https://github.com/NixOS/nixpkgs/commit/5009939ae35e1e76be2f04d01e75a47d75c76e77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5009939ae35e1e76be2f04d01e75a47d75c76e77..pull/523833/head))
Merge: [`064b515579c25759c33919bf5b70c36686d7da05`](https://github.com/NixOS/nixpkgs/commit/064b515579c25759c33919bf5b70c36686d7da05)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379967800

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523833-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ln8bsyy80yazg4a6bkribihi0hmn2ff5-errbot-6.2.0 \
  /nix/store/2dh873h9zx2rlw32765dvizm6yfxp9i3-errbot-6.2.0-dist \
  /nix/store/q1bnpbg0wq0zgzlmxwxy2y1z7n5n0gbw-heisenbridge-1.15.4 \
  /nix/store/rwdnkm7fnrg8mjai3xn5v7ywmdf5ssax-heisenbridge-1.15.4-dist \
  /nix/store/9arg3ihp46h48f7g9la6834j5dvap3f4-python3.13-irc-20.5.0 \
  /nix/store/7ldcrvc0ss9pwqaizydi9sn11k673w3a-python3.13-irc-20.5.0-dist \
  /nix/store/i73j3jsd83aqwfpvsigv45hjwl2nvh10-python3.14-irc-20.5.0 \
  /nix/store/fps00ip35wgy0s9a45gjjx11dxvy2ydz-python3.14-irc-20.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523833-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jn4iybizr3j5wz2qryf21ns0w7a8ccl0-heisenbridge-1.15.4 \
  /nix/store/rzqcbs5yfd0749rph4jvjvl8jk9y8rbs-heisenbridge-1.15.4-dist \
  /nix/store/6dhpm81gvys60yf1cnjfx5i9g2brxjdy-python3.13-irc-20.5.0 \
  /nix/store/p196kzdny2p0g6h6fwai53i93fc81yy5-python3.13-irc-20.5.0-dist \
  /nix/store/mk0j072hg9bkbmh2kycslcbr0315jhy8-python3.14-irc-20.5.0 \
  /nix/store/rkwnmndh1rzcvglcz1wrbyfx3qjgrk5k-python3.14-irc-20.5.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523833-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vkb77sf79cb1sdb9mz7kppzznpzzj8yd-heisenbridge-1.15.4 \
  /nix/store/dla9ybkk1mchb8xhjflqs1xzw0j4n0pi-heisenbridge-1.15.4-dist \
  /nix/store/ihzwxbnaiw6vkvl44clahxpzdlxlpdw5-python3.13-irc-20.5.0 \
  /nix/store/gac946c074h1qdhlyibnz12ml0zx56ag-python3.13-irc-20.5.0-dist \
  /nix/store/ydzp0qf76n7rrblgqa9v7lk57hfcxh28-python3.14-irc-20.5.0 \
  /nix/store/g9bm9nyg88kwgslrib8i0qcjml7k3820-python3.14-irc-20.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523833-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i69hgqvx34f3scvbkxa7dg6niwjfxggb-heisenbridge-1.15.4 \
  /nix/store/n1wz5ipwb42pw01j6rqxj2igc3lmgrz4-heisenbridge-1.15.4-dist \
  /nix/store/wpbyxq4arm0arblk61jglzdm3wzclski-python3.13-irc-20.5.0 \
  /nix/store/37qgja2jnpybqna3p9br1xinrzfivxam-python3.13-irc-20.5.0-dist \
  /nix/store/p1yimlkqwkrn0z893khan5ccxawwd38b-python3.14-irc-20.5.0 \
  /nix/store/0h2c2ywzn1lqi4p84wfcv1j22fms5gdx-python3.14-irc-20.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- errbot
- heisenbridge
- python313Packages.irc
- python314Packages.irc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- errbot

  :white_check_mark: 3 packages built:

- heisenbridge
- python313Packages.irc
- python314Packages.irc

---

errbot
<pre>DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;Plugins&#x27;
DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;Utils&#x27;
DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;FlowTest&#x27;
DEBUG    errbot.backends.test:test.py:339 Trigger shutdown
DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;test_backend&#x27;
INFO     errbot.plugin_manager:plugin_manager.py:628 Shutdown.
DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;core&#x27;
INFO     errbot.plugin_manager:plugin_manager.py:630 Bye.
DEBUG    errbot.storage:__init__.py:42 Closed storage &#x27;repomgr&#x27;
INFO     errbot.backends.test:test.py:521 Main bot thread quits
ERROR    errbot.backends.test:test.py:398 Message left in the outgoing queue during a test: Flow w1 started ....
=============================== warnings summary ===============================
errbot/utils.py:13
  /build/source/errbot/utils.py:13: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/flow_e2e_test.py::test_manual_flow - AssertionError: assert &#x27;Flow w1 started&#x27; in &#x27;You are in the flow w1, you ca...
=========== 1 failed, 207 passed, 7 deselected, 1 warning in 20.59s ============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- heisenbridge
- python313Packages.irc
- python314Packages.irc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- heisenbridge
- python313Packages.irc
- python314Packages.irc
