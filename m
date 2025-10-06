From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.outlines: 1.2.3 -> 1.2.5
Date: Mon, 06 Oct 2025 14:14:14 +0000
Message-ID: <449153.patch.23bc68d27146@nixpkgs.nixlore.dev>
In-Reply-To: <449153@nixpkgs.nixlore.dev>
References: <449153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449153/commits/23bc68d271460b98abc37de7e6471b1f7dc33d48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/outlines/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index dc5721df96f6..cc60387255a9 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage rec {
   pname = "outlines";
-  version = "1.2.3";
+  version = "1.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "outlines-dev";
     repo = "outlines";
     tag = version;
-    hash = "sha256-t1YSkFC56De9HkdDJN9WIpKDdHxZRfGRbFOtAiJxKUI=";
+    hash = "sha256-sfLIzyMWZBzeeDXdyENvCaRjyCon2T4Jm/FTnYh0rZ4=";
   };
 
   build-system = [
