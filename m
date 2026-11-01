From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.3.11 -> 1.4.62
Date: Sun, 01 Nov 2026 09:31:59 +0000
Message-ID: <581677.patch.7b84159dc7a2@nixpkgs.nixlore.dev>
In-Reply-To: <581677@nixpkgs.nixlore.dev>
References: <581677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581677/commits/7b84159dc7a2ac29b23c4dae0b60d80631d12f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 2 +-
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index 50dabdfd61ab..a12f00c51943 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,7 +15,7 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.3.11";
+  version = "1.4.62";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index dea31bc8769a..f027f99d8e8b 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.3.11/tar/kiro-ide-1.3.11-stable-linux-x64.tar.gz",
-    "hash": "sha256-U2oD22314cWMp5vnBT0bJAurC3HXnNiXXi1VY94I048="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.4.62/tar/kiro-ide-1.4.62-stable-linux-x64.tar.gz",
+    "hash": "sha256-k+77c6P3LNLUOw5iWfqoxRBZQs2RQQDus+RKRno2KCE="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.3.11/kiro-ide-1.3.11-stable-darwin-arm64.dmg",
-    "hash": "sha256-Ivs8SPFJc3AdsQJYN4IQROA+FGdLc/bPPp0kgxuy774="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.4.62/kiro-ide-1.4.62-stable-darwin-arm64.dmg",
+    "hash": "sha256-hPvkloQvjWP+olt6JTSsVfwWliF3F/n7QrabqbcZu+s="
   }
 }
