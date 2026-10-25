From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.8 -> 1.2026.9
Date: Sun, 25 Oct 2026 13:05:00 +0000
Message-ID: <578518.c6398004290@nixpkgs.nixlore.dev>
In-Reply-To: <578518@nixpkgs.nixlore.dev>
References: <578518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578518#issuecomment-6398004290
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578518`
Commit: `718213fec3ef9b49177729aa3ebc304b83643884`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- autosuspend

  :white_check_mark: 9 packages built:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml-plugin
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml

---

autosuspend
<pre>tests/test_checks_mpd.py .........                                       [ 61%]
tests/test_checks_smb.py ......                                          [ 63%]
tests/test_checks_stub.py .......                                        [ 65%]
tests/test_checks_systemd.py s.....................s.......              [ 73%]
tests/test_checks_util.py .............                                  [ 76%]
tests/test_checks_wakeup.py .......                                      [ 78%]
tests/test_checks_xorg.py ........................                       [ 84%]
tests/test_checks_xpath.py ......................                        [ 90%]
tests/test_config.py ....                                                [ 91%]
tests/test_ext_autosuspend.py ........                                   [ 93%]
tests/test_integration.py ..........                                     [ 96%]
tests/test_util.py ..                                                    [ 96%]
tests/test_util_systemd.py .............                                 [100%]

================ 380 passed, 2 skipped, 19 deselected in 3.59s =================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }</pre>
