From: "MatthewSabre" <MatthewSabre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: garage: Add `darwin` to platforms
Date: Wed, 04 Nov 2026 08:40:02 +0000
Message-ID: <583101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583101
X-GitHub-Login: MatthewSabre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Garage only lists `linux` as a supported platform, but it works without any patches or modification on `darwin`. Would it be possible to update the platform list?

Running checkPhase with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` shows the built-in tests pass, and then after using it in a devShell with `overrideAttrs`, my own application worked fine with it.

aarch64-darwin, nixpkgs 1c89083e451e891152365b799595cf7790a43325, garage_2/garage 2.5.0, build outputs `/nix/store/ffbnam9qz0f0bx1p0frcbcflrag3x9g2-garage-2.5.0.drv`, `/nix/store/46pd85lns072141g78y3bfp37ygyybzl-garage-2.5.0`

---

CC: @adamcstephens @NickCao @0x4A6F @teutat3s @herbetom 

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583101
