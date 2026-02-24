From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pywemo: 2.1.1 -> 2.1.2
Date: Tue, 24 Feb 2026 23:08:40 +0000
Message-ID: <493756.c3955237725@nixpkgs.nixlore.dev>
In-Reply-To: <493756@nixpkgs.nixlore.dev>
References: <493756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493756#issuecomment-3955237725
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493756`
Commit: [`db59dcaf7eea2b2c64b0d4a5394f9d2effb0245c`](https://github.com/NixOS/nixpkgs/commit/db59dcaf7eea2b2c64b0d4a5394f9d2effb0245c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db59dcaf7eea2b2c64b0d4a5394f9d2effb0245c..pull/493756/head))
Merge: [`f6e043051bc5b3f54cc981565eb3ce6f33a39fef`](https://github.com/NixOS/nixpkgs/commit/f6e043051bc5b3f54cc981565eb3ce6f33a39fef)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22373799760

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493756-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zwhjcfrn3vszgmyfnxgciy80nwyrkxv9-python3.13-pywemo-2.1.2 \
  /nix/store/3charih8az3a9j0zxf7dqyjvkravdwqw-python3.13-pywemo-2.1.2-dist \
  /nix/store/nnx4irdv68mc0a9vp4am3avv2rr1waab-python3.14-pywemo-2.1.2 \
  /nix/store/mwz9qbm8nazwrnldi0pxrr00v3xzshl4-python3.14-pywemo-2.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493756-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c3njnmramf4d0klj0rxf2gnnj50m0lp1-python3.13-pywemo-2.1.2 \
  /nix/store/dfr06d4rxb87yan5qia9ny8afw3wbqz9-python3.13-pywemo-2.1.2-dist \
  /nix/store/2l156acc6xwqmdp4vvh4d576678ickrz-python3.14-pywemo-2.1.2 \
  /nix/store/00426rlr1jag00rfbhyzq70dyiddmjlm-python3.14-pywemo-2.1.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493756-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kir1x00mp6w0grg5jiwnxrhwxn34y4zx-python3.13-pywemo-2.1.2 \
  /nix/store/kcjyhfpd4d4819z8nzr692y0pwhj3xjs-python3.13-pywemo-2.1.2-dist \
  /nix/store/db3i4kg6mnn09phvyb6110i0b3fpfr4r-python3.14-pywemo-2.1.2 \
  /nix/store/qdww46zn5rw6rxls0x6aza9knfp94mw4-python3.14-pywemo-2.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493756-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pg18k51zai9fmaznxhl8922dl1f5cnk1-python3.13-pywemo-2.1.2 \
  /nix/store/29zp5vgchx1mx6i0mwac8z5a7q1pgyfq-python3.13-pywemo-2.1.2-dist \
  /nix/store/5vncjisd044kcnq3pxs1wyqag0bidr3q-python3.14-pywemo-2.1.2 \
  /nix/store/c52wps1j5j9vij4rv9ibbcgxd1apsbyp-python3.14-pywemo-2.1.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.wemo

  :white_check_mark: 4 packages built:

- python313Packages.pywemo
- python313Packages.pywemo.dist
- python314Packages.pywemo
- python314Packages.pywemo.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.wemo
<pre>INFO:homeassistant.components.sensor:Setting up wemo.sensor
INFO:homeassistant.setup:Setting up light
INFO:homeassistant.components.light:Setting up wemo.light
INFO:homeassistant.helpers.entity_registry:Registered new light.wemo entity: light.wemodevicename
------------------------------ Captured log setup ------------------------------
2026-02-24 23:03:14.549 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded wemo from homeassistant.components.wemo
2026-02-24 23:03:14.550 INFO     MainThread homeassistant.setup:setup.py:393 Setting up wemo
2026-02-24 23:03:14.556 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded light from homeassistant.components.light
2026-02-24 23:03:14.558 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded sensor from homeassistant.components.sensor
2026-02-24 23:03:14.559 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-02-24 23:03:14.559 INFO     MainThread homeassistant.components.sensor:entity_platform.py:440 Setting up wemo.sensor
2026-02-24 23:03:14.561 INFO     MainThread homeassistant.setup:setup.py:393 Setting up light
2026-02-24 23:03:14.565 INFO     MainThread homeassistant.components.light:entity_platform.py:440 Setting up wemo.light
2026-02-24 23:03:14.566 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new light.wemo entity: light.wemodevicename
=========================== short test summary info ============================
FAILED tests/components/wemo/test_fan.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
FAILED tests/components/wemo/test_light_dimmer.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
FAILED tests/components/wemo/test_light_dimmer.py::test_turn_on_brightness - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
ERROR tests/components/wemo/test_init.py::test_static_with_upnp_failure - KeyError: None
==================== 3 failed, 90 passed, 1 error in 8.32s =====================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.wemo

  :white_check_mark: 4 packages built:

- python313Packages.pywemo
- python313Packages.pywemo.dist
- python314Packages.pywemo
- python314Packages.pywemo.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.wemo
<pre>2026-02-24 23:02:53.972 INFO     MainThread homeassistant.setup:setup.py:393 Setting up wemo
2026-02-24 23:02:53.980 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded sensor from homeassistant.components.sensor
2026-02-24 23:02:53.981 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded switch from homeassistant.components.switch
2026-02-24 23:02:53.982 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-02-24 23:02:53.983 INFO     MainThread homeassistant.components.sensor:entity_platform.py:440 Setting up wemo.sensor
2026-02-24 23:02:53.984 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-02-24 23:02:53.986 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up wemo.switch
2026-02-24 23:02:53.987 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new switch.wemo entity: switch.wemodevicename
----------------------------- Captured stderr call -----------------------------
WARNING:homeassistant.components.wemo.entity:Could not turn on for WemoDeviceName ()
------------------------------ Captured log call -------------------------------
2026-02-24 23:02:53.991 WARNING  SyncWorker_0 homeassistant.components.wemo.entity:entity.py:79 Could not turn on for WemoDeviceName ()
=========================== short test summary info ============================
FAILED tests/components/wemo/test_fan.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
FAILED tests/components/wemo/test_light_bridge.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
FAILED tests/components/wemo/test_light_dimmer.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
FAILED tests/components/wemo/test_light_dimmer.py::test_turn_on_brightness - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
FAILED tests/components/wemo/test_switch.py::test_available_after_update - AssertionError: assert &#x27;off&#x27; == &#x27;unavailable&#x27;
ERROR tests/components/wemo/test_init.py::test_static_with_upnp_failure - KeyError: None
==================== 5 failed, 88 passed, 1 error in 7.88s =====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pywemo
- python313Packages.pywemo.dist
- python314Packages.pywemo
- python314Packages.pywemo.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pywemo
- python313Packages.pywemo.dist
- python314Packages.pywemo
- python314Packages.pywemo.dist
