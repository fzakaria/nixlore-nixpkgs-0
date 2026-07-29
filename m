From: "svin24" <svin24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma pulls a Java dependency by default for blu-rays
Date: Wed, 29 Jul 2026 18:06:01 +0000
Message-ID: <547160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547160
X-GitHub-Login: svin24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you install a normal KDE Plasma desktop on NixOS, it currently pulls in a minimal Java runtime (~90 MB).

This happens because the media playback support includes Blu-ray features, and those features for some reason require Java. Most people in 2026 frankly just don't use Blu-ray discs.

It could probably comfortably become something that's turned off by default or turned into an option.

Image example:

https://github.com/user-attachments/assets/cdb49b2d-26e8-47d0-b6d8-58830decf03c

https://github.com/user-attachments/assets/0e5478d8-6ae7-415d-8ecf-a74f40074366

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547160
