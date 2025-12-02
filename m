From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildHomeAssistantComponent: run manifestRequirementsCheckHook independently of checkPhase
Date: Tue, 02 Dec 2025 17:05:34 +0000
Message-ID: <467204.c3603100917@nixpkgs.nixlore.dev>
In-Reply-To: <467204@nixpkgs.nixlore.dev>
References: <467204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467204#issuecomment-3603100917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467204`
Commit: `9dcea72b22ffcb9dac2f17b18b6c9cb96c66ce39`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.rct_power
- home-assistant-custom-components.volkswagen_we_connect_id

  :white_check_mark: 18 packages built:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.epex_spot
- home-assistant-custom-components.frigate
- home-assistant-custom-components.govee-lan
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.lednetwf_ble
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.omnik_inverter
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.scene_presets
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.yandex-station

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mitsubishi
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8xli5cfyl77m1n66cf4rcdl6v0l75l8q-python3.13-pymitsubishi-mitsubishi-0.4.0
checking for references to /build/ in /nix/store/8xli5cfyl77m1n66cf4rcdl6v0l75l8q-python3.13-pymitsubishi-mitsubishi-0.4.0...
patching script interpreter paths in /nix/store/8xli5cfyl77m1n66cf4rcdl6v0l75l8q-python3.13-pymitsubishi-mitsubishi-0.4.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/mitsubishi/manifest.json
  - pymitsubishi==0.4.0 not satisfied by version 0.4.1</pre>

home-assistant-custom-components.rct_power
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/x7w28h4d09ay9i8hzz51dc6k3nsvjsav-python3.13-weltenwort-rct_power-v0.14.1
checking for references to /build/ in /nix/store/x7w28h4d09ay9i8hzz51dc6k3nsvjsav-python3.13-weltenwort-rct_power-v0.14.1...
patching script interpreter paths in /nix/store/x7w28h4d09ay9i8hzz51dc6k3nsvjsav-python3.13-weltenwort-rct_power-v0.14.1
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/rct_power/manifest.json
  - rctclient==0.0.3 not satisfied by version 0.0.4</pre>

home-assistant-custom-components.volkswagen_we_connect_id
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/yrny0bnpjxsmx25f0hi5brp3cj1rw3cv-python3.13-mitch-dc-volkswagen_we-connect_id-0.2.6
checking for references to /build/ in /nix/store/yrny0bnpjxsmx25f0hi5brp3cj1rw3cv-python3.13-mitch-dc-volkswagen_we-connect_id-0.2.6...
patching script interpreter paths in /nix/store/yrny0bnpjxsmx25f0hi5brp3cj1rw3cv-python3.13-mitch-dc-volkswagen_we-connect_id-0.2.6
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/volkswagen_we_connect_id/manifest.json
  - Derivation attribute domain (volkswagen_we-connect_id) should match manifest domain (volkswagen_we_connect_id)
  - weconnect==0.60.8 not satisfied by version 0.60.10</pre>
