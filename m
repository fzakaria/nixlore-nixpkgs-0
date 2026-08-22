From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glabels-qt: 3.99-unstable-2025-12-03 -> 3.99-unstable-2026-05-23
Date: Sat, 22 Aug 2026 10:58:53 +0000
Message-ID: <555360.patch.71c6fef29872@nixpkgs.nixlore.dev>
In-Reply-To: <555360@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360/commits/71c6fef29872013aa0c4a186962c461f9bdabcfd
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/541234
---
 pkgs/by-name/gl/glabels-qt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index 840d944e913b..71dca99b3ae4 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "glabels-qt";
-  version = "3.99-unstable-2025-12-03";
+  version = "3.99-unstable-2026-05-23";
 
   src = fetchFromGitHub {
     owner = "j-evins";
     repo = "glabels-qt";
-    tag = "3.99-master602";
-    hash = "sha256-7MQufoU1GBvmZd8FRn331/PwmwQMuZeuFKQqViRI754=";
+    tag = "3.99-master638";
+    hash = "sha256-oi9WOzt3o+5QpfHeosCnbvDmLirE7jXaQUJ5ADd3LY4=";
   };
 
   nativeBuildInputs = [
