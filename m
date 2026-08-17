From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] picard: use pyproject's dependencies
Date: Mon, 17 Aug 2026 12:36:25 +0000
Message-ID: <553643.patch.6e4b2c728d10@nixpkgs.nixlore.dev>
In-Reply-To: <553643@nixpkgs.nixlore.dev>
References: <553643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553643/commits/6e4b2c728d10e9a3ef719bb18e1fcd4e4910f3c3
X-GitHub-Login: alikhamze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cf990d70a9ebc700190d5ec978f47b37c08a147)
---
 pkgs/by-name/pi/picard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 27148d5b1682..f6446d8d44dc 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -61,7 +61,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "pyobjc-framework-Cocoa"
   ];
 
-  propagatedBuildInputs =
+  dependencies =
     with pythonPackages;
     [
       charset-normalizer
