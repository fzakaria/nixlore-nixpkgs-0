From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.9.9 -> 0.10.0
Date: Thu, 08 Oct 2026 10:55:53 +0000
Message-ID: <571681.patch.46dbc594913f@nixpkgs.nixlore.dev>
In-Reply-To: <571681@nixpkgs.nixlore.dev>
References: <571681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571681/commits/46dbc594913fcae8b84702661abf13d3c40b7678
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 6637dc9854e0..036c8bdf7508 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.9.9";
+  version = "0.10.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-GkJ5xIIRWkm9RMNDmUXJMPlcOfO0VQnHDUlMs4dvYm8=";
+    hash = "sha256-J6/Woq2Ch8ksahNUqrdQST6Iz887RLJzk3/Hm40jj+k=";
   };
 
   nativeBuildInputs = [
