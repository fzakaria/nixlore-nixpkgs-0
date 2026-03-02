From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaes: raise on default IV
Date: Mon, 02 Mar 2026 12:27:49 +0000
Message-ID: <491877.c3984086596@nixpkgs.nixlore.dev>
In-Reply-To: <491877@nixpkgs.nixlore.dev>
References: <491877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491877#issuecomment-3984086596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491877`
Commit: `5ba1e251c913e1e7101ac246b53a6feb3787bf24`

---
### `x86_64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- hwi
- hwi.dist
- mautrix-telegram
- mautrix-telegram.dist
- python313Packages.ckcc-protocol
- python313Packages.ckcc-protocol.dist
- python313Packages.hwi
- python313Packages.hwi.dist
- python313Packages.pysatochip
- python313Packages.pysatochip.dist
- python314Packages.ckcc-protocol
- python314Packages.ckcc-protocol.dist
- python314Packages.hwi
- python314Packages.hwi.dist
- python314Packages.pysatochip
- python314Packages.pysatochip.dist

  :x: 17 packages failed to build:

- blockstream-electrs
- localstack
- localstack.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
- python313Packages.telethon
- python313Packages.telethon.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
- python314Packages.pyrogram
- python314Packages.pyrogram.dist
- python314Packages.telethon
- python314Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist

  :white_check_mark: 48 packages built:

- audible-cli
- audible-cli.dist
- electrum
- electrum.dist
- high-tide
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mtprotoproxy
- myfitnesspal (python313Packages.myfitnesspal)
- myfitnesspal.dist (python313Packages.myfitnesspal.dist)
- python313Packages.audible
- python313Packages.audible.dist
- python313Packages.browser-cookie3
- python313Packages.browser-cookie3.dist
- python313Packages.crownstone-core
- python313Packages.crownstone-core.dist
- python313Packages.crownstone-uart
- python313Packages.crownstone-uart.dist
- python313Packages.hydrogram
- python313Packages.hydrogram.dist
- python313Packages.pyaes
- python313Packages.pyaes.dist
- python313Packages.pyrogram
- python313Packages.pyrogram.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- python314Packages.audible
- python314Packages.audible.dist
- python314Packages.browser-cookie3
- python314Packages.browser-cookie3.dist
- python314Packages.crownstone-core
- python314Packages.crownstone-core.dist
- python314Packages.crownstone-uart
- python314Packages.crownstone-uart.dist
- python314Packages.hydrogram
- python314Packages.hydrogram.dist
- python314Packages.myfitnesspal
- python314Packages.myfitnesspal.dist
- python314Packages.pyaes
- python314Packages.pyaes.dist
- python314Packages.tidalapi
- python314Packages.tidalapi.dist
- tauon
- tauon.dist
- tests.home-assistant-component-tests.crownstone
- wapiti
- wapiti.dist
- zeronet-conservancy

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.51 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11842) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 16.89s

error: test failed, to rerun pass `--test electrum`</pre>

python313Packages.telethon
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/g1jlrv78xn1sgamzlm2aq9jm3n261455-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/update-docs.sh&quot;
Running phase: patchPhase
applying patch /nix/store/rk85kikh9rikv50r0w1ma47afszs7ka1-fix_async_test.patch
patching file tests/telethon/test_helpers.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file tests/telethon/test_helpers.py.rej</pre>

python314Packages.pyrogram
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/afyw46hr4gnlvj1k60ljr9ld3v9nb5wi-python3.14-pyrogram-2.0.106/lib/python3.14/site-packages/pyrogram/__init__.py&quot;, line 40, in &lt;module&gt;
    from .sync import idle, compose
  File &quot;/nix/store/afyw46hr4gnlvj1k60ljr9ld3v9nb5wi-python3.14-pyrogram-2.0.106/lib/python3.14/site-packages/pyrogram/sync.py&quot;, line 99, in &lt;module&gt;
    wrap(Methods)
    ~~~~^^^^^^^^^
  File &quot;/nix/store/afyw46hr4gnlvj1k60ljr9ld3v9nb5wi-python3.14-pyrogram-2.0.106/lib/python3.14/site-packages/pyrogram/sync.py&quot;, line 95, in wrap
    async_to_sync(source, name)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/store/afyw46hr4gnlvj1k60ljr9ld3v9nb5wi-python3.14-pyrogram-2.0.106/lib/python3.14/site-packages/pyrogram/sync.py&quot;, line 31, in async_to_sync
    main_loop = asyncio.get_event_loop()
  File &quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/asyncio/events.py&quot;, line 715, in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.</pre>
