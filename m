From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.paho-mqtt
Date: Wed, 22 Jul 2026 13:46:23 +0000
Message-ID: <544563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544563
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A python3Packages.paho-mqtt`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
python3.14-paho-mqtt> E           AssertionError: assert ['on_connect'..._unsubscribe'] == ['on_connect'...n_disconnect']
python3.14-paho-mqtt> E
python3.14-paho-mqtt> E             Right contains one more item: 'on_disconnect'
python3.14-paho-mqtt> E             Use -v to get more diff
python3.14-paho-mqtt> tests/test_client.py:1007: AssertionError
python3.14-paho-mqtt> ------------------------------ Captured log call -------------------------------
python3.14-paho-mqtt> ERROR    paho.mqtt.client:client.py:3273 Client is not connected. Socket: None). Last known Connection State: MQTT_CS_DISCONNECTED
python3.14-paho-mqtt> =========================== short test summary info ============================
python3.14-paho-mqtt> XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight
python3.14-paho-mqtt> = 4 failed, 157 passed, 1 deselected, 1 xfailed, 4 errors in 125.19s (0:02:05) =
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mario/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mario/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mario/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mario/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/84gly5jp9x1yc8nhh23jgr02vind56sb-lix-2.95.2/share`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@mog @dotlambda 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544563
