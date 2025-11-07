From: "ToxicPine" <ToxicPine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openrazer: 3.10.3 -> 3.11.0
Date: Fri, 07 Nov 2025 18:07:05 +0000
Message-ID: <459526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459526
X-GitHub-Login: ToxicPine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates OpenRazer to 3.11.0.
This release adds support for several new Razer devices and includes multiple bug fixes and internal improvements.

* **New Device Support:**
  * Razer Blade 14/16/18 (2025)
  * Razer Pro Click V2 / V2 Vertical Edition
  * Razer Firefly V2 Pro
  * Razer Tomahawk ATX
  * Razer Huntsman V3 Pro TKL
  * Razer Basilisk V3 Pro 35K Phantom Green Edition
  * Razer DeathAdder V4 Pro (wired & wireless)
  * Razer BlackWidow V4 Mini HyperSpeed
* **Fixes & Improvements:**
  * `razerkbd`: handle 48-byte raw events, fix Ornata V3 Tenkeyless keymap
  * `razermouse`: fix compile warning with `W=2`
  * `daemon`: introduce `DRIVER_MODE`, fix mypy issues, and clean up inheritance
  * enable driver mode for Basilisk V3 X HyperSpeed
  * fix media keys for DeathStalker V2 Pro
  * remove redundant transaction ID defaults

Upstream Changelog: [https://github.com/openrazer/openrazer/releases/tag/v3.11.0](https://github.com/openrazer/openrazer/releases/tag/v3.11.0)

* Built on platform:
  * [x] x86_64-linux
* Tested, as applicable:
  * [x] basic functionality tested (`razer-daemon`, device detection)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459526
base-commit: 70998ee012b1c8d0416bea19c6b52d8bf46e0eae
