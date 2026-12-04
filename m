From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.7 -> 1.20.0
Date: Fri, 04 Dec 2026 10:57:44 +0000
Message-ID: <597458.patch.b2f52dd8b5d6@nixpkgs.nixlore.dev>
In-Reply-To: <597458@nixpkgs.nixlore.dev>
References: <597458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597458/commits/b2f52dd8b5d6f8788d54294dfc5b11521a85263e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index eba557af2e7e..404910a59797 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.7";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6tLwogkV8R7A9lM9Gg1vDn1LxMB7yFxqTr2qSF/uKIM=";
+    hash = "sha256-Urmi9/LBrySZ39Ll/NlYrj30YTEYNY+57fOGi0jZQ4w=";
   };
 
   build-system = [ hatchling ];
