From: "geekiot-hub" <geekiot-hub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ergohaven-entropy: 0.3.20 -> 0.4.0, fix udev rule
Date: Fri, 16 Oct 2026 08:01:44 +0000
Message-ID: <574748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574748
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps entropy to 0.4.0 and fixes the shipped udev rule. Supersedes #564026.

Entropy >= 0.3.5 validates the contents of `59-vial.rules` at runtime and shows an upgrade banner if they are outdated: the `# Entropy Vial hidraw access v2` marker, the USB serial match, and the BLE match `KERNELS=="0005:E126:*"` are all required.

The rule is generated from the upstream installer `linux/udev/install-vial-rules.sh` and covers both USB and Bluetooth.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574748
base-commit: 77a2675641ab07b82c9bf16b808877413e427822
