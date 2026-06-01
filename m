From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.scalene: 2.2.1 -> 2.3.0
Date: Mon, 01 Jun 2026 21:01:02 +0000
Message-ID: <526865.patch.52c15f3e5bdf@nixpkgs.nixlore.dev>
In-Reply-To: <526865@nixpkgs.nixlore.dev>
References: <526865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526865/commits/52c15f3e5bdf860fa208cc4565473fb3f9ab121b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scalene/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
index c1d583cd9bba..39c9e87957c4 100644
--- a/pkgs/development/python-modules/scalene/default.nix
+++ b/pkgs/development/python-modules/scalene/default.nix
@@ -41,14 +41,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "scalene";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plasma-umass";
     repo = "scalene";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a8laU7w6DLNIxmfhis/PvYd0iQMSqiQ2j6WURbsWPxk=";
+    hash = "sha256-QvBi1a2fqcOEti80CmPyEc7Oj6zzPy4nhF7KUs+gnYk=";
   };
 
   patches = [
