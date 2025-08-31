From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipp: 25.05.1 -> 25.08.0
Date: Sun, 31 Aug 2025 13:35:48 +0000
Message-ID: <438905.patch.2765dd0a1669@nixpkgs.nixlore.dev>
In-Reply-To: <438905@nixpkgs.nixlore.dev>
References: <438905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438905/commits/2765dd0a1669d59b598db8d08df53a331eb360e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index 3d188c8aa78a..6c8d28ea2a4f 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "scipp";
-  version = "25.05.1";
+  version = "25.08.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     repo = "Scipp";
     # https://github.com/scipp/scipp/pull/3722
     tag = version;
-    hash = "sha256-AanXb+nF/YIZFuzG5UnoNPX97WScfPKuoSBY18uYt9k=";
+    hash = "sha256-s3whsNYqS7hsqvWX73E8KbDMUZTGWLgeqmN08tXPkwE=";
   };
   env = {
     SKIP_CONAN = "true";
