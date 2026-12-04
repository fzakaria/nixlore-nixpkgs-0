From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.5.37 -> 1.6.42
Date: Fri, 04 Dec 2026 21:28:41 +0000
Message-ID: <597671.patch.72aea0385946@nixpkgs.nixlore.dev>
In-Reply-To: <597671@nixpkgs.nixlore.dev>
References: <597671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597671/commits/72aea03859469b5d91e3c4bdc01b6a9f4370929a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 2 +-
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index 2e85018db088..26980c65a618 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,7 +15,7 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.5.37";
+  version = "1.6.42";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index d2aa3cb93966..fe4027a903b6 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.5.37/tar/kiro-ide-1.5.37-stable-linux-x64.tar.gz",
-    "hash": "sha256-evcMtprznaVp8MKzAEbNAF59f7BleC7u3mPWtCDj174="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.6.42/tar/kiro-ide-1.6.42-stable-linux-x64.tar.gz",
+    "hash": "sha256-fgGJLwo5C/I3jS5dtDfmD7VsGiljbYGYI/2CGVcYUK8="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.5.37/kiro-ide-1.5.37-stable-darwin-arm64.dmg",
-    "hash": "sha256-5vnpsAEHc0/43opb8YBrU5Gbcmtm/AsCqvCk7T83hsc="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.6.42/kiro-ide-1.6.42-stable-darwin-arm64.dmg",
+    "hash": "sha256-kC3L65cMNYWywq6k4KivosgHHQkaAYYmDB30jAZtkRo="
   }
 }
