From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python312Packages.libtmux: 0.46.1 -> 0.46.2
Date: Sun, 07 Dec 2025 22:27:59 +0000
Message-ID: <460720.c3623603887@nixpkgs.nixlore.dev>
In-Reply-To: <460720@nixpkgs.nixlore.dev>
References: <460720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460720#issuecomment-3623603887
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460720`
Commit: [`b82c34c0c4c6837268ca8e10254dd2f53718897a`](https://github.com/NixOS/nixpkgs/commit/b82c34c0c4c6837268ca8e10254dd2f53718897a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b82c34c0c4c6837268ca8e10254dd2f53718897a..pull/460720/head))
Merge: [`2bdef90361b76de764506a6825064e5d6457c53d`](https://github.com/NixOS/nixpkgs/commit/2bdef90361b76de764506a6825064e5d6457c53d)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20011219220

---
### `aarch64-darwin` (sandbox = relaxed)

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

---

Error logs: `aarch64-darwin`

python312Packages.libtmux
<pre>E     - $
        env        = &#x27;/nix/store/7jfjzlfpnbd3xvk3qfs7szcr71c1axi4-coreutils-9.7/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_gce3hp47)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_gce3hp47)
____________________________ test_capture_pane_end _____________________________
tests/test_pane.py:151: in test_capture_pane_end
    assert pane_contents == &quot;$&quot;
E   AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
E
E     - $
        env        = &#x27;/nix/store/7jfjzlfpnbd3xvk3qfs7szcr71c1axi4-coreutils-9.7/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane_end, Session($1 libtmux_pdikubsl)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_pdikubsl)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
FAILED tests/test_pane.py::test_capture_pane_end - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
======= 3 failed, 388 passed, 6 skipped, 2 deselected, 8 rerun in 43.36s =======</pre>

python313Packages.libtmux
<pre>tests/test_server.py .............................                       [ 76%]
tests/test_session.py ..........................s.s......                [ 85%]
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
        env        = &#x27;/nix/store/7jfjzlfpnbd3xvk3qfs7szcr71c1axi4-coreutils-9.7/bin/env&#x27;
        pane       = Pane(%2 Window(@2 2:capture_pane, Session($1 libtmux_ospk2djt)))
        pane_contents = &#x27;&#x27;
        session    = Session($1 libtmux_ospk2djt)
=========================== short test summary info ============================
FAILED tests/legacy_api/test_pane.py::test_capture_pane - AssertionError: assert &#x27;&#x27; == &#x27;$&#x27;
======= 1 failed, 390 passed, 6 skipped, 2 deselected, 3 rerun in 40.06s =======</pre>
