From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2c: use python3Minimal
Date: Tue, 03 Nov 2026 18:54:40 +0000
Message-ID: <582791.patch.d29807ba8f94@nixpkgs.nixlore.dev>
In-Reply-To: <582791@nixpkgs.nixlore.dev>
References: <582791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582791/commits/d29807ba8f94bc4f0376ed63cfbdb8cbbc741625
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re2c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/re2c/package.nix b/pkgs/by-name/re/re2c/package.nix
index b599af778afb..eaaf26d2eeba 100644
--- a/pkgs/by-name/re/re2c/package.nix
+++ b/pkgs/by-name/re/re2c/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   nix-update-script,
-  python3,
+  python3Minimal,
 
   # for passthru.tests
   ninja,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    python3
+    python3Minimal
   ];
 
   strictDeps = true;
