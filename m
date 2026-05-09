From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ledfx: 2.1.0 -> 2.1.8
Date: Sat, 09 May 2026 02:21:12 +0000
Message-ID: <512613.c4411102947@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613#issuecomment-4411102947
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512613`
Commit: [`a9f6a1fed056c278b6fbeb630526f34e70940df1`](https://github.com/NixOS/nixpkgs/commit/a9f6a1fed056c278b6fbeb630526f34e70940df1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9f6a1fed056c278b6fbeb630526f34e70940df1..pull/512613/head))
Merge: [`8d34629ef0e61bdc4834ecff85745728451cab81`](https://github.com/NixOS/nixpkgs/commit/8d34629ef0e61bdc4834ecff85745728451cab81)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25588737603

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- ledfx
- ledfx.dist
- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.audio-hotplug
- python313Packages.audio-hotplug.dist
- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.audio-hotplug
- python314Packages.audio-hotplug.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- ledfx
- ledfx.dist
- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.audio-hotplug
- python313Packages.audio-hotplug.dist
- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.audio-hotplug
- python314Packages.audio-hotplug.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- ledfx
- ledfx.dist
- python313Packages.audio-hotplug
- python313Packages.audio-hotplug.dist
- python314Packages.flux-led
- python314Packages.flux-led.dist
- python314Packages.led-ble
- python314Packages.led-ble.dist

  :white_check_mark: 32 packages built:

- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.flux-led
- python313Packages.flux-led.dist
- python313Packages.led-ble
- python313Packages.led-ble.dist
- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python313Packages.pyobjc-framework-CoreAudio
- python313Packages.pyobjc-framework-CoreAudio.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.audio-hotplug
- python314Packages.audio-hotplug.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist
- python314Packages.pyobjc-framework-CoreAudio
- python314Packages.pyobjc-framework-CoreAudio.dist

---

Error logs: `aarch64-darwin`

python313Packages.audio-hotplug
<pre>        callback_count = {&quot;count&quot;: 0}

        def failing_callback():
            callback_count[&quot;count&quot;] += 1
            raise ValueError(&quot;Test exception&quot;)

        debouncer = Debouncer(failing_callback, delay_ms=50)

        # Should not raise despite callback exception
        debouncer.trigger()
        time.sleep(0.1)

        # Verify callback was called
&gt;       assert callback_count[&quot;count&quot;] == 1
E       assert 0 == 1

tests/test_debounce.py:134: AssertionError
=========================== short test summary info ============================
FAILED tests/test_debounce.py::TestDebouncer::test_callback_exception_handled - assert 0 == 1
========================= 1 failed, 32 passed in 4.10s =========================</pre>

python314Packages.flux-led
<pre>        &quot;&quot;&quot;Return the model data.&quot;&quot;&quot;
&gt;       assert self._model_data is not None
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError

flux_led/base_device.py:271: AssertionError
=========================== short test summary info ============================
FAILED tests/test_aio.py::test_async_get_timers_times_out - flux_led.base_device.DeviceUnavailableException: 192.168.1.166: Cannot dete...
FAILED tests/test_aio.py::test_async_config_remotes_no_response - AssertionError
======================== 2 failed, 138 passed in 3.66s =========================
Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-445&#x27; coro=&lt;AIOWifiLedBulb.async_setup() done, defined at /nix/build/nix-8317-469325353/source/flux_led/aiodevice.py:110&gt; exception=DeviceUnavailableException(&#x27;192.168.1.166: Cannot determine protocol&#x27;)&gt;
Traceback (most recent call last):
  File &quot;/nix/build/nix-8317-469325353/source/flux_led/aiodevice.py&quot;, line 114, in async_setup
    await self._async_setup()
  File &quot;/nix/build/nix-8317-469325353/source/flux_led/aiodevice.py&quot;, line 120, in _async_setup
    await self._async_determine_protocol()
  File &quot;/nix/build/nix-8317-469325353/source/flux_led/aiodevice.py&quot;, line 875, in _async_determine_protocol
    raise DeviceUnavailableException(f&quot;{self.ipaddr}: Cannot determine protocol&quot;)
flux_led.base_device.DeviceUnavailableException: 192.168.1.166: Cannot determine protocol</pre>
