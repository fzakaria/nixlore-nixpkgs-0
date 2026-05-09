From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 17:30:46 +0000
Message-ID: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

My 2 in 1 won't auto rotate. monitor-sensor outputs correct orientation and display settings are configured correctly. The ui will enter tablet mode but not rotate.
```nix
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;
  hardware.sensor.iio.enable = true;
```

### Steps to reproduce

Enable iio-sensor-proxy and plasma6

### Expected behaviour

Rotate works like on gnome.

### Screenshots

_No response_

### Relevant log output

```console
➜ monitor-sensor
    Waiting for iio-sensor-proxy to appear
+++ iio-sensor-proxy appeared
=== Has accelerometer (orientation: undefined, tilt: undefined)
=== No ambient light sensor
=== No proximity sensor
=== No compass
    Accelerometer orientation changed: normal
    Tilt changed: tilted-down
    Tilt changed: face-down
    Tilt changed: tilted-down
    Accelerometer orientation changed: right-up
    Tilt changed: vertical
    Tilt changed: tilted-down
    Accelerometer orientation changed: left-up
    Tilt changed: face-down
    Accelerometer orientation changed: normal
    Tilt changed: tilted-down
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@NixOS/qt-kde 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518448
