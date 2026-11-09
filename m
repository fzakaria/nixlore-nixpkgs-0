From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uritools: 6.1.3 -> 7.0.1
Date: Mon, 09 Nov 2026 12:38:44 +0000
Message-ID: <585428.patch.204fa10f4f3d@nixpkgs.nixlore.dev>
In-Reply-To: <585428@nixpkgs.nixlore.dev>
References: <585428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585428/commits/204fa10f4f3d43e1edac4ad1f0c6ba5850f13338
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uritools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uritools/default.nix b/pkgs/development/python-modules/uritools/default.nix
index 677e2819e9d2..5ee86bbb27fc 100644
--- a/pkgs/development/python-modules/uritools/default.nix
+++ b/pkgs/development/python-modules/uritools/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uritools";
-  version = "6.1.3";
+  version = "7.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tkem";
     repo = "uritools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pZzsdl/q5Piul1Q2cLPkeRmZbW12ACKuI2OYbnG+rMc=";
+    hash = "sha256-7aH+vB6d4tenPrgEqFXe3ezx3Us0zQTI2FOsSfdSSWU=";
   };
 
   build-system = [
