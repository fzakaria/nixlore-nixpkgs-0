From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pantheon.elementary-maps: 8.1.0 -> 9.0.0
Date: Thu, 15 Oct 2026 16:11:34 +0000
Message-ID: <574518.patch.0b5cdc17ad72@nixpkgs.nixlore.dev>
In-Reply-To: <574518@nixpkgs.nixlore.dev>
References: <574518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574518/commits/0b5cdc17ad721e3246565ba1118e73311747a5c1
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/elementary-maps/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-maps/default.nix b/pkgs/desktops/pantheon/apps/elementary-maps/default.nix
index f6fb16c8e54f..575b753dd18e 100644
--- a/pkgs/desktops/pantheon/apps/elementary-maps/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-maps/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-maps";
-  version = "8.1.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "maps";
-    tag = finalAttrs.version;
-    hash = "sha256-tS8UnW/oNjLaUZ1XgGuAmeMrHEa2jbtBc0xMcTKki1k=";
+    rev = finalAttrs.version;
+    hash = "sha256-ZXJp6LoR7+3v6Gqs2y04M/+UJN2CTpijHnJozd4fAls=";
   };
 
   strictDeps = true;
