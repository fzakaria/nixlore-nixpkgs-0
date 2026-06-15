From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/upower: Missing ``ExpectBatteryRecalibration``
Date: Mon, 15 Jun 2026 13:25:15 +0000
Message-ID: <531958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531958
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPower 1.19.1 (which is already merged in both stable and unstable) introduced the ``ExpectBatteryRecalibration`` option in its configuration file. The default value is ``false`` and the option is a pure boolean option.

This option lets you override the logic which would have shut down your laptop while performing a battery recalibration. I've ran into the lack of this option while reading the relevant UPower/TLP documentation.

See here: https://linrunner.de/tlp/faq/battery.html#thinkpad-shuts-down-before-tlp-recalibrate-discharge-is-complete

Since the UPower NixOS module offers no way to append custom options, I need to file a report asking for the module to reflect the options presented in the program.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531958
