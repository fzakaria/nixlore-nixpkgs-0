From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.4.154 -> 1.5.37
Date: Wed, 25 Nov 2026 02:34:32 +0000
Message-ID: <592789.patch.a6014bd13d9e@nixpkgs.nixlore.dev>
In-Reply-To: <592789@nixpkgs.nixlore.dev>
References: <592789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592789/commits/a6014bd13d9ecba81ce2a2a4fd3937007508f274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 4 ++--
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index 43eecdb6cc52..2e85018db088 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,12 +15,12 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.4.154";
+  version = "1.5.37";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
   # workbench.action.showAboutDialog (Help: About)
-  vscodeVersion = "1.131.0";
+  vscodeVersion = "1.145.0";
 
   executableName = "kiro";
   longName = "Kiro";
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index dee3f2348917..d2aa3cb93966 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.4.154/tar/kiro-ide-1.4.154-stable-linux-x64.tar.gz",
-    "hash": "sha256-uzIWUEtPSCpn4GI7n45yKAhTrFTUGfACsdetQDkxPGk="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.5.37/tar/kiro-ide-1.5.37-stable-linux-x64.tar.gz",
+    "hash": "sha256-evcMtprznaVp8MKzAEbNAF59f7BleC7u3mPWtCDj174="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.4.154/kiro-ide-1.4.154-stable-darwin-arm64.dmg",
-    "hash": "sha256-SquqaRnumauUbUQ++fIjbBpDedJ7/RGBB3VXhmjkpyQ="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.5.37/kiro-ide-1.5.37-stable-darwin-arm64.dmg",
+    "hash": "sha256-5vnpsAEHc0/43opb8YBrU5Gbcmtm/AsCqvCk7T83hsc="
   }
 }
