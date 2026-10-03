From: "Thomas Bemme" <thomas.bemme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 156.0.1-1 -> 157.0-1
Date: Sat, 03 Oct 2026 16:06:02 +0000
Message-ID: <569883.patch.0c51e11560d5@nixpkgs.nixlore.dev>
In-Reply-To: <569883@nixpkgs.nixlore.dev>
References: <569883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569883/commits/0c51e11560d54098ce8f3972f38f12e00551dea3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15c785eee94a3028251bd884f4c782a35f49b517)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  2 ++
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 86773237b7c7..2dde23ea7ba5 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -26,6 +26,7 @@ rec {
 
   extraPreConfigure = ''
     export MOZ_TELEMETRY_REPORTING=
+    export MOZ_PKG_VERSION=${packageVersion}
   '';
 
   extraPostPatch = ''
@@ -41,6 +42,7 @@ rec {
     rm -rf toolkit/components/ml/vendor/openai
 
     cp -r ${source}/themes/browser .
+    cp ${source}/assets/icons/* browser/themes/shared/icons/
     cp ${source}/assets/search-config-v2.json services/settings/dumps/main/search-config-v2.json
     cp ${source}/assets/search-config-icons.json services/settings/dumps/main/search-config-icons.json
     cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c services/settings/dumps/main/search-config-icons
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 8f1f48272d59..58f258cb79fc 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "156.0.1-1",
+  "packageVersion": "157.0-1",
   "source": {
-    "rev": "156.0.1-1",
-    "hash": "sha256-XPHluJoaPEerOw6FRhBCXd/B5Ndrr72MR3fjJaH7xsY="
+    "rev": "157.0-1",
+    "hash": "sha256-9LXeUWGZaGRmFf/mCgUZ9l13LYGlT4PCR33sHySte6Y="
   },
   "firefox": {
-    "version": "156.0.1",
-    "hash": "sha512-gKMqeSaLZyIG9Ud8pr/eYgy3QZsnqsCQ4B8G3waZDuC72Bu1xKp4rB0O2yaxM7HG+hHLZSJEXszXDILnGaJNWw=="
+    "version": "157.0",
+    "hash": "sha512-0MF4gQKQT+g7++7NvfvUAzdD6bt5H/cGPKSipyFGxyLgyH+3UxsyvpSR9bFSmWA2QZcVDCd0LgrqPO/NE+0N3g=="
   }
 }
