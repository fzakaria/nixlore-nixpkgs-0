From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.aodhclient: 3.11.0 -> 3.12.0
Date: Fri, 30 Oct 2026 11:21:19 +0000
Message-ID: <580938.patch.c270083ff0aa@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/c270083ff0aab0560b729c3f77f5f1ae61a99fb1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-aodhclient/compare/3.11.0...3.12.0
---
 pkgs/development/python-modules/aodhclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aodhclient/default.nix b/pkgs/development/python-modules/aodhclient/default.nix
index 49bcde20b2cc..bddfaa622598 100644
--- a/pkgs/development/python-modules/aodhclient/default.nix
+++ b/pkgs/development/python-modules/aodhclient/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aodhclient";
-  version = "3.11.0";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-aodhclient";
     tag = finalAttrs.version;
-    hash = "sha256-vyrs7QewZknxB1fovZQRhOJe3G9J5YEN4cIHeLrnvrU=";
+    hash = "sha256-hLdnyq0G/HKYsKna87PPD0nRuaK4nEtP9heerE+Z/sw=";
   };
 
   env.PBR_VERSION = finalAttrs.version;
