From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.clion: 2026.2.0.1 -> 2026.2.2
Date: Mon, 10 Aug 2026 08:16:36 +0000
Message-ID: <551044.patch.c87bf0a28b60@nixpkgs.nixlore.dev>
In-Reply-To: <551044@nixpkgs.nixlore.dev>
References: <551044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551044/commits/c87bf0a28b60c8fd144d6b9121e7cee241be0cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/clion.nix             | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index 972213c543c8..fce062be234e 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -22,16 +22,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1.tar.gz";
-      hash = "sha256-3/SNgt6bpr0aIQWmTJnvkgftdZE0M5wcE/LDS1Hk4R0=";
+      url = "https://download.jetbrains.com/cpp/CLion-2026.2.2.tar.gz";
+      hash = "sha256-TgqzsHEKI8i2y6jHIwGlIoI2Xt11BtthtFhqvCHqbf4=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-IG2U2v9mTk+GCbB9jJVoX5hKju37+DfqRiMtxu8b8bo=";
+      url = "https://download.jetbrains.com/cpp/CLion-2026.2.2-aarch64.tar.gz";
+      hash = "sha256-L+ZZWAYfyz+ZpBHOlBVHr1E7mlc8eAhjz6yuMiAnE6A=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-nkkJ80rc1bApEBMZT0ZjZQcnhkzAG3i1p9GhQUA4gT4=";
+      url = "https://download.jetbrains.com/cpp/CLion-2026.2.2-aarch64.dmg";
+      hash = "sha256-UU/QPlLT8QH8eY+H8I3uwha+rIZLaniwT5CV4V1a6Jg=";
     };
   };
   # update-script-end: urls
@@ -45,8 +45,8 @@ in
   product = "CLion";
 
   # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.321";
+  version = "2026.2.2";
+  buildNumber = "262.10315.131";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
