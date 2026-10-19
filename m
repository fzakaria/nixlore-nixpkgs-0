From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use writableTmpDirAsHomeHook
Date: Mon, 19 Oct 2026 03:17:53 +0000
Message-ID: <575735.c6258893025@nixpkgs.nixlore.dev>
In-Reply-To: <575735@nixpkgs.nixlore.dev>
References: <575735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575735#issuecomment-6258893025
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575735`
Commit: `fc57890627284aaaae877ed8f85b1892626f9adc`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- checkov

  ❌ 6 packages failed to build:

- meerk40t
- pywal16
- pacu
- project-graph
- gtg
- pdf-mcp

  ✅ 63 packages built:

- credhub-cli
- dapr-cli
- chawan
- asm-lsp
- circup
- cargo-geiger
- everest-mons
- backblaze-b2
- ggh
- globalping-cli
- glooctl
- git-archive-all
- dooit
- dooit-extras
- hcp
- k8sgpt
- kbs2
- jrnl
- ktunnel
- kubevpn
- lgogdownloader
- linkchecker
- arc-theme
- leet-helix
- flare-floss
- mise
- mktxp
- mobroute
- devpi-client
- mpd-sima
- oauth2l
- odin2
- gnome-calculator
- autokey
- openjk
- plumber
- mepo
- packj
- scalingo
- silicon
- spacetimedb
- sqlcmd
- sqlpkg-cli
- step-ca
- substudy
- suitesparse-graphblas
- neovim-remote
- swayr
- swayrbar
- troubadix
- twitch-cli
- volatility3
- swaglyrics
- scap-security-guide
- wizer
- waymore
- styx
- ktailctl
- stump
- wayle
- zapzap
- castero
- minigalaxy

---

Error logs: `x86_64-linux`

meerk40t
<pre>  Document type : LHYMICRO-GL file
  File version: 1.0.01
  Copyright: Unknown
  Creator-Software: MeerK40t v0.0.0-testing

  %0%0%0%0%
- IBzzzvRzzzzzz|tS1P
?           ^^^^^
+ IBzzzvRzzzvS1P
?           ^
- ICV2490731016000027CNLBS1EDz139RzzzvTz139LzzzvFNSE-
?                                  ^^^       ^^^
+ ICV2490731016000027CNLBS1EDz139Rz139Tz139Lz139FNSE-
?                                  ^^^       ^^^

----------------------------------------------------------------------
Ran 258 tests in 248.705s

FAILED (failures=2, errors=4)</pre>

pywal16
<pre>stripping (with command strip and flags -S -p) in /nix/store/h9r2mpf3ycj5idhn6f22203qzmvz5ymk-pywal16-3.8.15/lib /nix/store/h9r2mpf3ycj5idhn6f22203qzmvz5ymk-pywal16-3.8.15/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/h9r2mpf3ycj5idhn6f22203qzmvz5ymk-pywal16-3.8.15/bin/wal&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --prefix PATH : /nix/store/8v793n92zi6apwmazy23gqhc8raszg6p-imagemagick-7.1.2-34/bin
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

project-graph
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/qrarjdsd7vy8bnplswl9kf7mcay7xfiv-project-graph-3.0.8/bin/project-graph&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:72:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

pdf-mcp
<pre>
tests/test_parallel.py:125: AssertionError
______ TestBoundedHelpers.test_run_page_bounded_captures_worker_exception ______

self = &lt;tests.test_parallel.TestBoundedHelpers object at 0x7fffdfd782b0&gt;

    def test_run_page_bounded_captures_worker_exception(self):
        from pdf_mcp.parallel import _run_page_bounded, PageError

        res = _run_page_bounded(_raise_worker, 3, page_timeout=10)
        assert isinstance(res, PageError)
&gt;       assert &quot;boom 3&quot; in res.detail
E       AssertionError: assert &#x27;boom 3&#x27; in &#x27;page timed out after 10s&#x27;
E        +  where &#x27;page timed out after 10s&#x27; = PageError(&#x27;page timed out after 10s&#x27;).detail

tests/test_parallel.py:142: AssertionError
=========================== short test summary info ============================
FAILED tests/test_parallel.py::TestBoundedHelpers::test_run_page_bounded_returns_result - AssertionError: assert PageError(&#x27;page timed out after 10s&#x27;) == 36
FAILED tests/test_parallel.py::TestBoundedHelpers::test_run_page_bounded_captures_worker_exception - AssertionError: assert &#x27;boom 3&#x27; in &#x27;page timed out after 10s&#x27;
===== 2 failed, 921 passed, 23 skipped, 2 deselected in 568.85s (0:09:28) ======</pre>
