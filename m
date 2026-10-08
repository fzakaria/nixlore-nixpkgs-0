From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-opendisplay: 7.16.0 -> 7.17.1
Date: Thu, 08 Oct 2026 17:36:53 +0000
Message-ID: <571807.patch.e1e5037f1acb@nixpkgs.nixlore.dev>
In-Reply-To: <571807@nixpkgs.nixlore.dev>
References: <571807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571807/commits/e1e5037f1acb7451b24eb007d04975f0217b946c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-opendisplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index 5158e4b76dc3..02323fb5997b 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-opendisplay";
-  version = "7.16.0";
+  version = "7.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-92b1Xp/rzH6XqnWz+z6/B0YUHCt8F8qIax4ECyR6PzA=";
+    hash = "sha256-V6KtUPN7WGnSduEmNW6mM1YBtkOH9SF64fTMpGwDd6U=";
   };
 
   build-system = [ hatchling ];
