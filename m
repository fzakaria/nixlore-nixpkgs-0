From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibm-plex: add webfont output
Date: Thu, 23 Apr 2026 13:34:46 +0000
Message-ID: <512780.patch.77e0fffe2f58@nixpkgs.nixlore.dev>
In-Reply-To: <512780@nixpkgs.nixlore.dev>
References: <512780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512780/commits/77e0fffe2f58a6b06e29b40df601b1b3cb155b25
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 55d7a173298c..aa16c8884815 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -38,6 +38,11 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ installFonts ];
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
