From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzip3: 1.5.3 -> 1.5.4
Date: Mon, 07 Sep 2026 21:30:51 +0000
Message-ID: <561041.patch.b99ff14a032f@nixpkgs.nixlore.dev>
In-Reply-To: <561041@nixpkgs.nixlore.dev>
References: <561041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561041/commits/b99ff14a032fcd048d37f680c6bb411f5e149bd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzip3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bz/bzip3/package.nix b/pkgs/by-name/bz/bzip3/package.nix
index e70cb63a5a95..2f7bdb1b9ba2 100644
--- a/pkgs/by-name/bz/bzip3/package.nix
+++ b/pkgs/by-name/bz/bzip3/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bzip3";
-  version = "1.5.3";
+  version = "1.5.4";
 
   outputs = [
     "bin"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "iczelia";
     repo = "bzip3";
     tag = finalAttrs.version;
-    hash = "sha256-SOouMUctxsAJdkt84rJBaCbK23GKmXRH9nVgGdDodsk=";
+    hash = "sha256-uLL87HbohLNTm+Pq96iNlN+zqjG/bxCV7BJk1H7DvgY=";
   };
 
   postPatch = ''
