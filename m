From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.6a -> 3.7
Date: Wed, 20 May 2026 17:37:09 +0000
Message-ID: <522296.c4500960396@nixpkgs.nixlore.dev>
In-Reply-To: <522296@nixpkgs.nixlore.dev>
References: <522296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522296#issuecomment-4500960396
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522296`
Commit: [`7623d780d7e4735b244070d933449ad7ff86a70d`](https://github.com/NixOS/nixpkgs/commit/7623d780d7e4735b244070d933449ad7ff86a70d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7623d780d7e4735b244070d933449ad7ff86a70d..pull/522296/head))
Merge: [`5d5a23b2876ace792ee6452230be50b9134791c0`](https://github.com/NixOS/nixpkgs/commit/5d5a23b2876ace792ee6452230be50b9134791c0)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26176906047

---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python314Packages.libtmux
- python314Packages.libtmux.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- skim
- skim.man
- skim.vim
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- vimPlugins.skim
- wemux

---
### `aarch64-linux`

  :white_check_mark: 30 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python314Packages.libtmux
- python314Packages.libtmux.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- skim
- skim.man
- skim.vim
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- vimPlugins.skim
- wemux

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 26 packages built:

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
- python314Packages.libtmux
- python314Packages.libtmux.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- skim
- skim.man
- skim.vim
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- vimPlugins.skim
- wemux

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- arsenal
- arsenal.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python314Packages.libtmux
- python314Packages.libtmux.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- tmuxp
- tmuxp.dist

  :white_check_mark: 14 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- skim.man
- skim.vim
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- vimPlugins.skim
- wemux

---

Error logs: `aarch64-darwin`

python313Packages.libtmux
<pre>        window     = Window(@2 2:window_with_environment, Session($1 libtmux_yxa3eiwn))
_____________ test_new_window_with_environment[multiple_env_vars] ______________
tests/test_session.py:343: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
           ^^^^^^^^^^^^^^^^^^^^^^^
E   IndexError: list index out of range
        env        = &#x27;/nix/store/y0ha8v4gh5vnwwmp2r0msfbdlvgwv2np-coreutils-9.11/bin/env&#x27;
        environment = {&#x27;ENV_VAR_1&#x27;: &#x27;window_1&#x27;, &#x27;ENV_VAR_2&#x27;: &#x27;window_2&#x27;}
        k          = &#x27;ENV_VAR_1&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_xb31fa9i)))
        session    = Session($1 libtmux_xb31fa9i)
        test_id    = &#x27;multiple_env_vars&#x27;
        v          = &#x27;window_1&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_xb31fa9i))
=========================== short test summary info ============================
FAILED tests/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_pane.py::test_capture_pane_end - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[single_env_var] - AssertionError: assert &#x27;$ window&#x27; == &#x27;window&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[multiple_env_vars] - IndexError: list index out of range
======= 4 failed, 618 passed, 3 deselected, 8 rerun in 67.31s (0:01:07) ========</pre>

python314Packages.libtmux
<pre>        window     = Window(@2 2:window_with_environment, Session($1 libtmux_vd4ngfum))
_____________ test_new_window_with_environment[multiple_env_vars] ______________
tests/test_session.py:343: in test_new_window_with_environment
    assert pane.capture_pane()[-2] == v
           ^^^^^^^^^^^^^^^^^^^^^^^
E   IndexError: list index out of range
        env        = &#x27;/nix/store/y0ha8v4gh5vnwwmp2r0msfbdlvgwv2np-coreutils-9.11/bin/env&#x27;
        environment = {&#x27;ENV_VAR_1&#x27;: &#x27;window_1&#x27;, &#x27;ENV_VAR_2&#x27;: &#x27;window_2&#x27;}
        k          = &#x27;ENV_VAR_1&#x27;
        pane       = Pane(%2 Window(@2 2:window_with_environment, Session($1 libtmux_ak4j7o93)))
        session    = Session($1 libtmux_ak4j7o93)
        test_id    = &#x27;multiple_env_vars&#x27;
        v          = &#x27;window_1&#x27;
        window     = Window(@2 2:window_with_environment, Session($1 libtmux_ak4j7o93))
=========================== short test summary info ============================
FAILED tests/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_pane.py::test_capture_pane_end - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[single_env_var] - AssertionError: assert &#x27;$ window&#x27; == &#x27;window&#x27;
FAILED tests/test_session.py::test_new_window_with_environment[multiple_env_vars] - IndexError: list index out of range
======= 4 failed, 618 passed, 3 deselected, 8 rerun in 70.46s (0:01:10) ========</pre>
