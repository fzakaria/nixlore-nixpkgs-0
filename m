From: "james-conn" <james-conn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm-enso-os-greeter: package is broken
Date: Sun, 19 Jul 2026 23:44:28 +0000
Message-ID: <543653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543653
X-GitHub-Login: james-conn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program segfaults when you type any input into the password box.  Given that this package is (1) [archived upstream since 2024](https://github.com/nick92/Enso-OS) and (2) seems like it will be removed from nixpkgs in the next release (see #543492), I think this package should be marked as broken in the 26.05 channel.

Ordinarily, I would write a more detailed bug report for an issue like this, but given the two reasons I listed above, I think marking as broken is preferable to a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543653
