From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotools: 2.2.3 -> 2.2.4
Date: Thu, 01 Oct 2026 03:49:13 +0000
Message-ID: <568873.patch.b60319a3c510@nixpkgs.nixlore.dev>
In-Reply-To: <568873@nixpkgs.nixlore.dev>
References: <568873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568873/commits/b60319a3c51063300b2a3515f082c08952c1ead6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiotools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix
index a7aa00124854..b714f2767cb7 100644
--- a/pkgs/development/python-modules/aiotools/default.nix
+++ b/pkgs/development/python-modules/aiotools/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiotools";
-  version = "2.2.3";
+  version = "2.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "achimnol";
     repo = "aiotools";
     tag = finalAttrs.version;
-    hash = "sha256-uIG3JPqep4NGtZa7Qo8SOK9Ca1GNKyuBasFtwR9oG8U=";
+    hash = "sha256-oBguMNOj3n9yq6La1WiZTZUmpDTu6zuVj87cQsX7Fk8=";
   };
 
   build-system = [
