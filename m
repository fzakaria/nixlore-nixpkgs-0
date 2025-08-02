From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java 25 Support Tracking Issue
Date: Sat, 02 Aug 2025 14:35:16 +0000
Message-ID: <430389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430389
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is for tracking and discussion of Java 25 support in 5 critical JDK packages:

* openjdk
* temurin-bin
* zulu
* graalvm-ce
* graalvm-oracle

"Available" status by package:

- [x] openjdk -- Merged: https://nixpk.gs/pr-tracker.html?pr=446346
- [x] temurin-bin -- Merged: https://nixpk.gs/pr-tracker.html?pr=443894
- [x] zulu -- Merged: https://nixpk.gs/pr-tracker.html?pr=443517
- [x] graalvm-ce -- Merged: https://nixpk.gs/pr-tracker.html?pr=444049
- [x] graalvm-oracle -- Merged: https://nixpk.gs/pr-tracker.html?pr=443470

"Set Default" status by package:

- [ ] openjdk
- [ ] temurin-bin
- [ ] zulu -- PR #443523
- [x] graalvm-ce -- Merged: https://nixpk.gs/pr-tracker.html?pr=444049
- [x] graalvm-oracle -- Merged: https://nixpk.gs/pr-tracker.html?pr=443476

We are also tracking **Gradle 9.1.0** because Java packages built with `gradle` will need `gradle_9`, version 9.1.0 to compile for JDK 25:

- [x] `gradle_9` 9.1.0 -- Merged: https://nixpk.gs/pr-tracker.html?pr=434086

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430389
