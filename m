From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mediawiki: do not clear session cache on every start"
Date: Sat, 30 May 2026 18:07:55 +0000
Message-ID: <526055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526055
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#507422

```
applying patch /nix/store/5j9h8b7szg27fa0wyqjjlaq49mq1kvyk-keep-session-object-cache.diff
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/includes/Installer/DatabaseUpdater.php b/includes/Installer/DatabaseUpdater.php
|index 8ed996b9dee..733a3210096 100644
|--- a/includes/Installer/DatabaseUpdater.php
|+++ b/includes/Installer/DatabaseUpdater.php
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526055
base-commit: bfd8926f2749cbe6e4608aadc148f33c23901790
