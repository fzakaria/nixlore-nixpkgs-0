From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch-unwrapped: 2.71.0 -> 2.72.0
Date: Mon, 07 Dec 2026 02:46:56 +0000
Message-ID: <598566.patch.3cabbb67e074@nixpkgs.nixlore.dev>
In-Reply-To: <598566@nixpkgs.nixlore.dev>
References: <598566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598566/commits/3cabbb67e07403b9b420662ee21542d28c01b87f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
index bc42c50db84a..935aaffcab64 100644
--- a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
+++ b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
@@ -48,7 +48,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch-unwrapped";
-  version = "2.71.0";
+  version = "2.72.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-qjE9El3e91V6EGlxYDt5oYAa5y8NtC+7w4Isv+txzec=";
+    hash = "sha256-5X8TOTVey1xtVNUdom0ZZOjrDlRrBI2bxZz8P3Ul2F0=";
   };
 
   outputs = [
