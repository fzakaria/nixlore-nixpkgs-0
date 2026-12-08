From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.2.3 -> 0.2.4
Date: Tue, 08 Dec 2026 23:39:59 +0000
Message-ID: <599636.patch.b865e2aa9274@nixpkgs.nixlore.dev>
In-Reply-To: <599636@nixpkgs.nixlore.dev>
References: <599636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599636/commits/b865e2aa9274b363c7518ecb229f37099a030fdb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b9131f865f02731ca4c3f2f0de0cdef53d5c584)
---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index f2df3883c12e..e66976ff44ce 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.2.3";
+  version = "0.2.4";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-66QvyoFIEbU9iNqJMzvb+Pnt8cvgY1ViNI7nuxukdCk=";
+    hash = "sha256-/1OjOfwomzo/F9Mt5nEwlI1Hjhoa4bC4va/CqiWpXo4=";
   };
 
-  cargoHash = "sha256-fAKjGQUKnYQGL07jHCNqkHXHDInY1xAjAuUAXmFFfaw=";
+  cargoHash = "sha256-D1ziNgfHSuf9RJNWvZlA97/yUBOJ9HtVE7kcUc71uTE=";
 
   nativeBuildInputs = [
     cmake
