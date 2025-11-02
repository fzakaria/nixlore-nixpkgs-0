From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.torch-audiomentations: cleanup, skip failing tests
Date: Sun, 02 Nov 2025 15:57:17 +0000
Message-ID: <457825.c3478065473@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825#issuecomment-3478065473
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457825`
Commit: `d66426eb9234a38ddba2cf6b95bd1fefeeadb740`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist

---

Error logs: `x86_64-linux`

python312Packages.pyannote-audio
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/lg2b5sy16ghw6f2h6kz2ga6qvkh9clzf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/lg2b5sy16ghw6f2h6kz2ga6qvkh9clzf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/lg2b5sy16ghw6f2h6kz2ga6qvkh9clzf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

python313Packages.pyannote-audio
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/n90yhjhm8gmy1asji4j7vbq1xzbx56rk-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/n90yhjhm8gmy1asji4j7vbq1xzbx56rk-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/n90yhjhm8gmy1asji4j7vbq1xzbx56rk-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

---

Error logs: `aarch64-linux`

python312Packages.pyannote-audio
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/khzs46yv2f9kb1jdgy4fw9j7xp6phw5j-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/khzs46yv2f9kb1jdgy4fw9j7xp6phw5j-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/khzs46yv2f9kb1jdgy4fw9j7xp6phw5j-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

python313Packages.pyannote-audio
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/xp80vdj77ymydmxafi14kr0y7lzgyh6s-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/xp80vdj77ymydmxafi14kr0y7lzgyh6s-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/xp80vdj77ymydmxafi14kr0y7lzgyh6s-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

---

Error logs: `x86_64-darwin`

python312Packages.pyannote-audio
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/fnada02q7c39gk1xjxz6kza4ayzaq0p1-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/za9dq5i69r4r2syr2vlkgv0hq45aa1xf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/za9dq5i69r4r2syr2vlkgv0hq45aa1xf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/za9dq5i69r4r2syr2vlkgv0hq45aa1xf-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

python313Packages.pyannote-audio
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/gjxhn2xsx7dcs7agmkzxpfyvh0m6ak34-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/gjxhn2xsx7dcs7agmkzxpfyvh0m6ak34-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/gjxhn2xsx7dcs7agmkzxpfyvh0m6ak34-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pyannote-audio
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/amnm5l9wmqkzk2paibhy81vp690dhrdk-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4y9861hnrp87wb77lp69js7wzd073chw-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/4y9861hnrp87wb77lp69js7wzd073chw-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/4y9861hnrp87wb77lp69js7wzd073chw-python3.12-pyannote-audio-3.4.0/lib/python3.12/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>

python313Packages.pyannote-audio
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/avxhdqgglh634ksf7ghfyg424fzn98f7-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/__init__.py&quot;, line 29, in &lt;module&gt;
    from .core.inference import Inference
  File &quot;/nix/store/avxhdqgglh634ksf7ghfyg424fzn98f7-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/inference.py&quot;, line 35, in &lt;module&gt;
    from pyannote.audio.core.io import AudioFile
  File &quot;/nix/store/avxhdqgglh634ksf7ghfyg424fzn98f7-python3.13-pyannote-audio-3.4.0/lib/python3.13/site-packages/pyannote/audio/core/io.py&quot;, line 60, in &lt;module&gt;
    ) -&gt; torchaudio.AudioMetaData:
         ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;torchaudio&#x27; has no attribute &#x27;AudioMetaData&#x27;</pre>
