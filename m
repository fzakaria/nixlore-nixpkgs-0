From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-i18nmessageid: 8.2 -> 8.4
Date: Fri, 28 Aug 2026 18:09:55 +0000
Message-ID: <557462.patch.4a0d64c8d17d@nixpkgs.nixlore.dev>
In-Reply-To: <557462@nixpkgs.nixlore.dev>
References: <557462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557462/commits/4a0d64c8d17d784f906b95b37983cef2612b4a2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/zope-i18nmessageid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-i18nmessageid/default.nix b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
index 0d25f8b20f37..528c24988628 100644
--- a/pkgs/development/python-modules/zope-i18nmessageid/default.nix
+++ b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "zope-i18nmessageid";
-  version = "8.2";
+  version = "8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.i18nmessageid";
     tag = version;
-    hash = "sha256-JDCbk7zh+9Ic5T3Pt1apQDN1Q59cLUdk5KCAIu5mlC4=";
+    hash = "sha256-O7hIVC3j8lzbxW3JM05rVXskRuFGJPzciENqkcajklw=";
   };
 
   build-system = [ setuptools ];
