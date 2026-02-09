From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] which: split info & man outputs
Date: Mon, 09 Feb 2026 13:26:51 +0000
Message-ID: <488729.patch.cc6942718a98@nixpkgs.nixlore.dev>
In-Reply-To: <488729@nixpkgs.nixlore.dev>
References: <488729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488729/commits/cc6942718a98a06d035a8a0fe573fd322a3f627c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/which/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index dc4442577ce8..a8f4f1f53d02 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://ftp.gnu.org/gnu/which/";
   };
 
+  outputs = [
+    "out"
+    "info"
+    "man"
+  ];
+
   meta = {
     homepage = "https://www.gnu.org/software/which/";
     description = "Shows the full path of (shell) commands";
