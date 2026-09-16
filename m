From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug] Suspend broken on ThinkPad X13 Gen 4, Type 21EX-009FGE
Date: Wed, 16 Sep 2026 13:50:49 +0000
Message-ID: <563903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563903
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the latest mainline kernel 7.3 RC3 but suspend still seems broken. Screen is blank and suspend LED pulsing but fan still spinning. Can resume with any key press.

- BIOS: N3OET40W (1.23)
- CPU/GPU: Intel Raptor Lake-P, Iris Xe Graphics (i915/xe)
- WiFi/BT: Intel AX211 (iwlwifi)
- WWAN: Quectel EM05-G
- Fingerprint: Goodix USB2.0 MISC
- Smartcard: Alcor Micro AU9540

mem_sleep: s2idle only (no deep/S3)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563903
