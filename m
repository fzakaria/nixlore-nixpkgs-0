From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] zapzap: 7.4.5 -> 7.5.1
Date: Thu, 26 Nov 2026 11:21:41 +0000
Message-ID: <593578.patch.46dc1680a177@nixpkgs.nixlore.dev>
In-Reply-To: <593578@nixpkgs.nixlore.dev>
References: <593578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593578/commits/46dc1680a177fcabf8681c2d4e1ebc04e8926594
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96c049bdbf58c01c7fb53e0e675a50a039a3cfad)
---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index bcb209bf851f..bd4fe3848320 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -25,14 +25,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "7.4.5";
+  version = "7.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-cJUNOUaS39WKJrlM+jYezTGHw5obGsn6bmpyyqWg5tc=";
+    hash = "sha256-11XHhb7uwygcCIPV1mQydMtj4mXnjtzxxd+JNftHx7w=";
   };
 
   nativeBuildInputs = [
