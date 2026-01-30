From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screenfetch: split doc & man
Date: Fri, 30 Jan 2026 13:39:39 +0000
Message-ID: <485329.patch.8197253de885@nixpkgs.nixlore.dev>
In-Reply-To: <485329@nixpkgs.nixlore.dev>
References: <485329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485329/commits/8197253de8856fa9b0c89ba853d07d2fd3f16413
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenfetch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/screenfetch/package.nix b/pkgs/by-name/sc/screenfetch/package.nix
index 96620e10bd25..0eb42a463723 100644
--- a/pkgs/by-name/sc/screenfetch/package.nix
+++ b/pkgs/by-name/sc/screenfetch/package.nix
@@ -74,6 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   meta = {
     description = "Fetches system/theme information in terminal for Linux desktop screenshots";
     longDescription = ''
