From: "marcg03" <marcg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: fix `mbrola.patch`
Date: Sat, 12 Sep 2026 07:02:23 +0000
Message-ID: <562203.c5644348263@nixpkgs.nixlore.dev>
In-Reply-To: <562203@nixpkgs.nixlore.dev>
References: <562203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562203#issuecomment-5644348263
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562203`
Commit: `854a40207eb41a2b90839f931939f66d37d65367`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.crawl4ai
- python314Packages.crawl4ai

  ❌ 6 packages failed to build:

- calibre
- jogger
- convertx
- python313Packages.piper-phonemize
- python314Packages.piper-phonemize
- unbook

  ✅ 53 packages built:

- aider-chat-with-help
- aider-chat-full
- alpaca
- arcan
- arcan-wrapped
- arcan-all-wrapped
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- calibre-no-speech
- durden-wrapped
- ekho
- emacspeak
- espeak (espeak-ng)
- espeakup
- gruut-ipa (python314Packages.gruut-ipa)
- klavaro
- mob
- gruut
- open-webui
- piper-phonemize
- pipeworld-wrapped
- prio-wrapped
- phonemizer
- paperless-ngx
- python313Packages.espeak-phonemizer
- python313Packages.gruut
- python313Packages.gruut-ipa
- python313Packages.daft
- python313Packages.langchain-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.phonemizer
- python313Packages.sentence-transformers
- python313Packages.misaki
- python313Packages.txtai
- python314Packages.espeak-phonemizer
- python314Packages.gruut
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.sentence-transformers
- python314Packages.daft
- speechd
- python313Packages.kokoro
- python314Packages.txtai
- xarcan
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

calibre
<pre>  File &quot;/build/calibre-9.14.0/src/calibre/ebooks/oeb/polish/tests/container.py&quot;, line 33, in test_clone
    c1 = get_container(book, tdir=tdir)
  File &quot;/build/calibre-9.14.0/src/calibre/ebooks/oeb/polish/tests/container.py&quot;, line 22, in get_container
    return _gc(*args, **kwargs)
  File &quot;/build/calibre-9.14.0/src/calibre/ebooks/oeb/polish/container.py&quot;, line 1668, in get_container
    ebook = ebook_cls(path, log=log or default_log, tdir=tdir)
  File &quot;/build/calibre-9.14.0/src/calibre/ebooks/oeb/polish/container.py&quot;, line 1247, in __init__
    raise InvalidEpub(&#x27;OPF file does not exist at location pointed to by META-INF/container.xml&#x27;)
calibre.ebooks.oeb.polish.container.InvalidEpub: OPF file does not exist at location pointed to by META-INF/container.xml

Ran 425 tests in 50.0s
OK: 413  FAIL: 0  ERROR: 1  SKIP: 11

Slowest tests:
    18.5s  calibre.db.tests.fts_api.FTSAPITest.test_fts_pool
    16.9s  calibre.db.tests.fts_api.FTSAPITest.test_fts_search
    13.9s  calibre.utils.test_lock.IPCLockTest.test_single_instance
    12.9s  calibre.db.tests.legacy.LegacyTest.test_legacy_setters
    11.7s  calibre.db.tests.filesystem.FilesystemTest.test_export_import</pre>

jogger
<pre>     |  ^^^^^^^^
hint: Use [class@AlertDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcements.blp line 4 column 32:
   4 |template $VoiceAnnouncements : Adw.PreferencesWindow {
     |                               ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcement_triggers.blp line 16 column 39:
  16 |template $VoiceAnnouncementTriggers : Adw.PreferencesWindow {
     |                                      ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

[17/18] Generating data/jogger_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
FAILED: [code=101] src/jogger
/nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/w20n3pmhhd1av9llykxa3gd21c9jsm8l-cargo-1.98.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/jogger src/jogger
ninja: build stopped: subcommand failed.</pre>

python313Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/n34n3fn6k9p6a525ppr2h9k9gnd86azk-python3.13-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/5n6mxkzw7r371lyh69hkfia7n75gizyj-python3.13-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/5n6mxkzw7r371lyh69hkfia7n75gizyj-python3.13-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/5n6mxkzw7r371lyh69hkfia7n75gizyj-python3.13-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/2kfh9qs60ydmfiqar3a81b50fyvn922r-python3.14-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/lsqrcqbwwbsp95fzkc02z4v09lhf6wk1-python3.14-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/lsqrcqbwwbsp95fzkc02z4v09lhf6wk1-python3.14-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/lsqrcqbwwbsp95fzkc02z4v09lhf6wk1-python3.14-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
