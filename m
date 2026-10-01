From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whenever: 0.10.5 -> 0.11.0b2
Date: Thu, 01 Oct 2026 07:50:57 +0000
Message-ID: <568923.patch.041e7380a8f3@nixpkgs.nixlore.dev>
In-Reply-To: <568923@nixpkgs.nixlore.dev>
References: <568923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568923/commits/041e7380a8f37c485156beb6673988df59010351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whenever/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 7767a5601904..77070f7623ea 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.10.5";
+  version = "0.11.0b2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "whenever";
     tag = version;
-    hash = "sha256-axysocowBamYcNZ9IS58SefSltWC8mdO1Ovf65vMxTk=";
+    hash = "sha256-NI00V6zm0ndD/Mx5w+nC8tmVGUl1z3hk8vKHx2vQijg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
