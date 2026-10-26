From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: 4.8.3 -> 4.8.4
Date: Mon, 26 Oct 2026 09:53:26 +0000
Message-ID: <579041.c6413125893@nixpkgs.nixlore.dev>
In-Reply-To: <579041@nixpkgs.nixlore.dev>
References: <579041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579041#issuecomment-6413125893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579041`
Commit: `62adf4758ec70252e90c7a8a7aec542adc6a860d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- newelle

  ✅ 37 packages built:

- ctranslate2
- hns
- lacus
- markitdown
- markitdown-mcp
- python313Packages.ctranslate2
- frigate
- alpaca
- python313Packages.faster-whisper
- python313Packages.argostranslate
- convertx
- python313Packages.translatehtml
- python313Packages.speechrecognition
- libretranslate
- python314Packages.ctranslate2
- python313Packages.argos-translate-files
- python314Packages.faster-whisper
- python313Packages.lacuscore
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.libretranslate
- python314Packages.translatehtml
- python313Packages.libretranslate
- python314Packages.tami4edgeapi
- python314Packages.whisperx
- whisperx
- wyoming-faster-whisper
- whisper-ctranslate2
- python314Packages.argostranslate
- python313Packages.pypasser
- python314Packages.lacuscore
- python313Packages.markitdown
- python314Packages.argos-translate-files
- python313Packages.tami4edgeapi
- tests.home-assistant-components.tami4
- python313Packages.whisperx

---

newelle
<pre>Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Removing /nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;mimeinfoPreFixupPhase&quot;}
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0
checking for references to /build/ in /nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0...
patching script interpreter paths in /nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/v6r1laygw7wpx6l8iid14ifdpf2zp5wk-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin</pre>
