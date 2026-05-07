From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bleak: cleanup, adopt
Date: Thu, 07 May 2026 16:47:18 +0000
Message-ID: <517078.c4399140119@nixpkgs.nixlore.dev>
In-Reply-To: <517078@nixpkgs.nixlore.dev>
References: <517078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517078#issuecomment-4399140119
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517078 -p home-assistant.tests.components.bluetooth`
Commit: [`6e3f3a1062c828ec6608e009018cdbff396296a9`](https://github.com/NixOS/nixpkgs/commit/6e3f3a1062c828ec6608e009018cdbff396296a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e3f3a1062c828ec6608e009018cdbff396296a9..pull/517078/head))
Merge: [`639b6012e6815066e389592050a435d4df817180`](https://github.com/NixOS/nixpkgs/commit/639b6012e6815066e389592050a435d4df817180)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25509369182

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant.tests.components.bluetooth

---

Error logs: `x86_64-linux`

home-assistant.tests.components.bluetooth
<pre>tests/components/bluetooth/test_init.py::test_wrapped_instance_with_service_uuids_with_coro_callback
  /build/source/tests/components/bluetooth/test_init.py:2709: DeprecationWarning: HaBleakScannerWrapper.register_detection_callback() is deprecated and will be removed in a future release; bleak already removed this method from BleakScanner. Pass detection_callback to the HaBleakScannerWrapper constructor instead.
    scanner.register_detection_callback(_device_detected)

tests/components/bluetooth/test_init.py::test_wrapped_instance_with_broken_callbacks
  /build/source/tests/components/bluetooth/test_init.py:2763: DeprecationWarning: HaBleakScannerWrapper.register_detection_callback() is deprecated and will be removed in a future release; bleak already removed this method from BleakScanner. Pass detection_callback to the HaBleakScannerWrapper constructor instead.
    scanner.register_detection_callback(_device_detected)

tests/components/bluetooth/test_init.py::test_wrapped_instance_changes_uuids
  /build/source/tests/components/bluetooth/test_init.py:2814: DeprecationWarning: HaBleakScannerWrapper.register_detection_callback() is deprecated and will be removed in a future release; bleak already removed this method from BleakScanner. Pass detection_callback to the HaBleakScannerWrapper constructor instead.
    scanner.register_detection_callback(_device_detected)

tests/components/bluetooth/test_init.py::test_wrapped_instance_changes_filters
  /build/source/tests/components/bluetooth/test_init.py:2870: DeprecationWarning: HaBleakScannerWrapper.register_detection_callback() is deprecated and will be removed in a future release; bleak already removed this method from BleakScanner. Pass detection_callback to the HaBleakScannerWrapper constructor instead.
    scanner.register_detection_callback(_device_detected)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/bluetooth/test_models.py::test_wrapped_bleak_client_local_adapter_only - TypeError: BleakClientBlueZDBus.__init__() missing 1 required keyword-only ...
=========== 1 failed, 234 passed, 1 skipped, 202 warnings in 15.55s ============</pre>
