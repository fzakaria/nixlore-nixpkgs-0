From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eigenpy: 3.11.0 -> 3.12.0
Date: Sun, 31 Aug 2025 00:52:24 +0000
Message-ID: <438768.patch.82f8471b2207@nixpkgs.nixlore.dev>
In-Reply-To: <438768@nixpkgs.nixlore.dev>
References: <438768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438768/commits/82f8471b22072f5a7ccf3d1fd6dc4c4c83976d3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eigenpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 746e3a6a2d3e..6f74e193cfb3 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "eigenpy";
-  version = "3.11.0";
+  version = "3.12.0";
   pyproject = false; # Built with cmake
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = "eigenpy";
     tag = "v${version}";
-    hash = "sha256-BCsEW7eXlCnVILaB+1j0rFDuCkJ6Rs2HJMzTqNsMfzs=";
+    hash = "sha256-U4uL0knGJFpD14Gc32lgTZlw7QlXHMEqTnp0bmHJRU8=";
   };
 
   outputs = [
