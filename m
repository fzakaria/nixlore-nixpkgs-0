From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.4.62 -> 1.4.154
Date: Thu, 12 Nov 2026 14:43:07 +0000
Message-ID: <587221.patch.8f88a8a6ce24@nixpkgs.nixlore.dev>
In-Reply-To: <587221@nixpkgs.nixlore.dev>
References: <587221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587221/commits/8f88a8a6ce24a24fbe1c9266dd917362183426d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 2 +-
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index a12f00c51943..43eecdb6cc52 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,7 +15,7 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.4.62";
+  version = "1.4.154";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index f027f99d8e8b..dee3f2348917 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.4.62/tar/kiro-ide-1.4.62-stable-linux-x64.tar.gz",
-    "hash": "sha256-k+77c6P3LNLUOw5iWfqoxRBZQs2RQQDus+RKRno2KCE="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.4.154/tar/kiro-ide-1.4.154-stable-linux-x64.tar.gz",
+    "hash": "sha256-uzIWUEtPSCpn4GI7n45yKAhTrFTUGfACsdetQDkxPGk="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.4.62/kiro-ide-1.4.62-stable-darwin-arm64.dmg",
-    "hash": "sha256-hPvkloQvjWP+olt6JTSsVfwWliF3F/n7QrabqbcZu+s="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.4.154/kiro-ide-1.4.154-stable-darwin-arm64.dmg",
+    "hash": "sha256-SquqaRnumauUbUQ++fIjbBpDedJ7/RGBB3VXhmjkpyQ="
   }
 }
