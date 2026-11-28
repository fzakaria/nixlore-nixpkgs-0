From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.looptime: disable failing time-based tests on all platforms
Date: Sat, 28 Nov 2026 00:23:21 +0000
Message-ID: <593891.c7230873029@nixpkgs.nixlore.dev>
In-Reply-To: <593891@nixpkgs.nixlore.dev>
References: <593891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593891#issuecomment-7230873029
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593891`
Commit: `47ef79ec9ab634fea8e1df7c7f836e086d609e5d`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.disnake
- python314Packages.disnake

  ✅ 51 packages built:

- alpaca
- libretranslate
- owocr
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.k-diffusion
- python313Packages.kmock
- python313Packages.kokoro
- python313Packages.kopf
- python313Packages.langchain-fireworks
- python313Packages.libretranslate
- python313Packages.looptime
- python313Packages.pysbd
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.kmock
- python314Packages.kokoro
- python314Packages.kopf
- python314Packages.langchain-fireworks
- python314Packages.libretranslate
- python314Packages.looptime
- python314Packages.pysbd
- python314Packages.skrl
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.wandb

---

python313Packages.disnake
<pre>ERROR tests/test_events.py::test_wait_for[client-thread_create] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_wait_for[client-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_wait_for[bot-thread_create] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_wait_for[bot-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener[client-on_guild_remove] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener[client-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener[bot-on_guild_remove] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener[bot-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener__implicit[client] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_addremove_listener__implicit[bot] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen[client-on_guild_role_create] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen[client-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen[bot-on_guild_role_create] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen[bot-event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen__implicit[client] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listen__implicit[bot] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listener[on_automod_rule_update] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listener[event1] - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_events.py::test_listener__implicit - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=================== 1 failed, 594 passed, 21 errors in 6.30s ===================</pre>

python314Packages.disnake
<pre>    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing socket &lt;socket.socket fd=7, family=1, type=1, proto=0&gt;: None
    |
    +---------------- 3 ----------------
    | Traceback (most recent call last):
    |   File &quot;/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/lib/python3.14/asyncio/base_events.py&quot;, line 759, in __del__
    |     _warn(f&quot;unclosed event loop {self!r}&quot;, ResourceWarning, source=self)
    |     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | ResourceWarning: unclosed event loop &lt;_UnixSelectorEventLoop running=False closed=False debug=False&gt;
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File &quot;/nix/store/1gh1n7snhh2x7hx0gn4dw6xr5f7wpj23-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function BaseEventLoop.__del__ at 0xfffff5e045c0&gt;: None
    |
    +------------------------------------</pre>
