From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.28 -> 2.3.29
Date: Mon, 16 Nov 2026 23:52:50 +0000
Message-ID: <589241.patch.59eae6eeaef7@nixpkgs.nixlore.dev>
In-Reply-To: <589241@nixpkgs.nixlore.dev>
References: <589241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589241/commits/59eae6eeaef7989a59c15adb73fa70d1f2fc1800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.28...2.3.29

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.29
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index fcacd2892c9e..3a1a031f93dc 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.28";
+  version = "2.3.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-RnSn7DB6g/bmFYIfvpSDkhcqPyaU8rQQuiMLA05OKss=";
+    hash = "sha256-VJ0JULgJhUE6NlJGlr70QVEtOSqetutBTzDbLlc0fPw=";
   };
 
   build-system = [
