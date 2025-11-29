From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Sat, 29 Nov 2025 18:14:43 +0000
Message-ID: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces #412971. It also relates to #426427 and fixes #412715. 

- `pycharm-community-src` and `idea-community-src` are renamed to `pycharm-oss` and `idea-oss` with a warning for the old aliases also informing users of the changes Jetbrains made. I checked with how the Open Source versions are supposed to be built, they are built just like Community was.
- `pycharm-community-bin` and `idea-community-bin` are not updated anymore and now raise a warning
- `pycharm-professional` and `idea-ultimate` are renamed to `pycharm` and `idea` with a warning
- `writerside` and `aqua` now throw a warning when used, to be removed in 26.05
- No packages are updated yet, I have prepared that for a later PR.

To be done for 26.05 (should do this shortly before next release):
- Remove `pycharm-community-src`, `idea-community-src`, `pycharm-professional`, `idea-ultimate`
- Remove `pycharm-community-bin`, `idea-community-bin`, remove the `community` entries from the `ides.json` and remove the `pycharm-community` and `idea-community` aliases
- Remove `writerside`, `aqua` and their entries from the `ides.json`
- Clean up other TODOs I added

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466331
base-commit: 1306659b587dc277866c7b69eb97e5f07864d8c4
