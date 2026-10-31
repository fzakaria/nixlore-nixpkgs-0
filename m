From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onedrive-personal-sdk: 0.1.7 -> 0.2.0
Date: Sat, 31 Oct 2026 18:27:10 +0000
Message-ID: <580371.c6547427472@nixpkgs.nixlore.dev>
In-Reply-To: <580371@nixpkgs.nixlore.dev>
References: <580371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580371#issuecomment-6547427472
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580371`
Commit: `bd699e78044ae1e62c98c0155b7080f29b520387`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- music-assistant

  ✅ 4 packages built:

- python314Packages.onedrive-personal-sdk
- python313Packages.onedrive-personal-sdk
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business

---

music-assistant
<pre>    async def _until(self, condition: Callable[[], bool]) -&gt; None:
        for _ in range(20_000):
            if condition():
                return
            await asyncio.sleep(0)
&gt;       raise AssertionError(&quot;playback loop stalled&quot;)
E       AssertionError: playback loop stalled

tests/providers/sendspin/test_dsp_channel_alignment.py:284: AssertionError
=============================== warnings summary ===============================
tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
FAILED tests/providers/sendspin/test_dsp_channel_alignment.py::test_join_fanout_before_history_feed_keeps_alignment - AssertionError: playback loop stalled
===== 1 failed, 13230 passed, 10 skipped, 1 warning in 1017.83s (0:16:57) ======</pre>
