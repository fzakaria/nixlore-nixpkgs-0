From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.25 -> 2.3.28
Date: Fri, 13 Nov 2026 10:48:42 +0000
Message-ID: <587604.patch.94eb6093a29c@nixpkgs.nixlore.dev>
In-Reply-To: <587604@nixpkgs.nixlore.dev>
References: <587604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587604/commits/94eb6093a29cbb4a27a1e1dbe82446f0e60848c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.25...2.3.28

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.28
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 1712c2f643dc..fcacd2892c9e 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.25";
+  version = "2.3.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-513yiFwGPzpE/b58A03+6OZW9TwiFIEKGCyw+1sH8wA=";
+    hash = "sha256-RnSn7DB6g/bmFYIfvpSDkhcqPyaU8rQQuiMLA05OKss=";
   };
 
   build-system = [
