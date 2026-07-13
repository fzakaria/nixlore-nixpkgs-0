From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add end to end MBROLA support for eSpeak and voice tests
Date: Mon, 13 Jul 2026 18:21:06 +0000
Message-ID: <541467.c4961208249@nixpkgs.nixlore.dev>
In-Reply-To: <541467@nixpkgs.nixlore.dev>
References: <541467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541467#issuecomment-4961208249
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541467`
Commit: `92f35afc162246c341dca59db474a3d34cb59e2e`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- jogger
- python313Packages.daft
- python313Packages.txtai
- python314Packages.daft
- python314Packages.txtai

  :white_check_mark: 58 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- arcan
- arcan-all-wrapped
- arcan-wrapped
- calibre
- calibre-no-speech
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- convertx
- durden-wrapped
- ekho
- emacspeak
- espeak (espeak-ng)
- espeakup
- gruut (python314Packages.gruut)
- gruut-ipa (python314Packages.gruut-ipa)
- klavaro
- mbrola
- mbrola-voices
- mob
- open-webui
- phonemizer (python314Packages.phonemizer)
- piper-phonemize
- piper-tts
- pipeworld-wrapped
- prio-wrapped
- python313Packages.crawl4ai
- python313Packages.espeak-phonemizer
- python313Packages.gruut
- python313Packages.gruut-ipa
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.piper-phonemize
- python313Packages.sentence-transformers
- python314Packages.crawl4ai
- python314Packages.espeak-phonemizer
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.piper-phonemize
- python314Packages.sentence-transformers
- speechd
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- wordbook
- wyoming-piper
- xarcan

---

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
/nix/store/cp7wjv1pl4wapfk48svvizxd089v9h0a-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/wjqh444sdwagpwyw25wdhk9rxl77rn6c-cargo-1.96.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/jogger src/jogger
ninja: build stopped: subcommand failed.</pre>
