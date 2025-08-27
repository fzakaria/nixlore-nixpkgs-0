From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fitdecode: 0.10.0 -> 0.11.0
Date: Wed, 27 Aug 2025 18:26:02 +0000
Message-ID: <437611.patch.d248088bb687@nixpkgs.nixlore.dev>
In-Reply-To: <437611@nixpkgs.nixlore.dev>
References: <437611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437611/commits/d248088bb687ec6db5b70f1473482c3617cbc948
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fitdecode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fitdecode/default.nix b/pkgs/development/python-modules/fitdecode/default.nix
index 26897582c6fa..f8e45d3814c9 100644
--- a/pkgs/development/python-modules/fitdecode/default.nix
+++ b/pkgs/development/python-modules/fitdecode/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "fitdecode";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "polyvertex";
     repo = "fitdecode";
     tag = "v${version}";
-    hash = "sha256-pW1PgJGqFL2reOYYfpGnQ4WoYFKGMNY8iQJzyHYOly8=";
+    hash = "sha256-3NoJHPql5mVQ+h2InM8tp7LIuR2znJyaawISarr688Q=";
   };
 
   build-system = [
