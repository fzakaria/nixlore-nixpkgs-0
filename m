From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: skip crashing test
Date: Sat, 14 Nov 2026 23:14:08 +0000
Message-ID: <588383.c6885728478@nixpkgs.nixlore.dev>
In-Reply-To: <588383@nixpkgs.nixlore.dev>
References: <588383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588383#issuecomment-6885728478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588383`
Commit: `ff0cee5b681787297fb515382045215898935077`

---
### `aarch64-linux`

  ❌ 9 packages failed to build:

- python314Packages.daft
- python313Packages.daft
- python314Packages.pyannote-audio
- whisper-ctranslate2
- python314Packages.whisperx
- whisperx
- python313Packages.pyannote-audio
- python313Packages.whisperx
- music-assistant

  ✅ 30 packages built:

- python313Packages.beat-this
- python313Packages.torchaudio
- python313Packages.torch-pitch-shift
- python313Packages.torch-audiomentations
- python313Packages.torchcrepe
- python313Packages.speechbrain
- python314Packages.beat-this
- python314Packages.silero-vad
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python313Packages.encodec
- python314Packages.torch-audiomentations
- python313Packages.silero-vad
- python314Packages.sentence-transformers
- python314Packages.llama-index-embeddings-huggingface
- aider-chat-with-help
- python314Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.encodec
- python314Packages.speechbrain
- python314Packages.langchain-huggingface
- python313Packages.manifest-ml
- python313Packages.langchain-huggingface
- python313Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers
- aider-chat-full
- open-webui
- paperless-ngx

---

music-assistant
<pre>
        buf.fill(_make_source(max_size), source_name=&quot;test&quot;)
        await asyncio.sleep(0.1)

&gt;       assert buf._eof_received
E       assert False
E        +  where False = &lt;music_assistant.controllers.streams.audio_buffer.AudioBuffer object at 0xffffe2c83130&gt;._eof_received

tests/controllers/streams/test_audio_buffer.py:1036: AssertionError
=============================== warnings summary ===============================
tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
FAILED tests/controllers/streams/test_audio_buffer.py::test_seekable_no_eviction_after_eof - assert False
====== 1 failed, 13396 passed, 10 skipped, 1 warning in 375.41s (0:06:15) ======</pre>
