From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl8Packages.pgtcl: 3.3.1 -> 3.3.2
Date: Tue, 08 Dec 2026 11:11:40 +0000
Message-ID: <599193.patch.1bde6f555139@nixpkgs.nixlore.dev>
In-Reply-To: <599193@nixpkgs.nixlore.dev>
References: <599193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599193/commits/1bde6f555139fad873a5442b9263063d9b929d5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
index 0c571d62a82e..81e16bb4ca28 100644
--- a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
@@ -8,13 +8,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "pgtcl";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "Pgtcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+1qwU5ukbaeTHoOIIj1xU9XR7AvtkHnssIcNLLFDLjY=";
+    hash = "sha256-IN1qKDEjzNJG0J0ZygCSLD4sxhFCUvZUhfxC8+SqtHY=";
   };
 
   nativeBuildInputs = [
