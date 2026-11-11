From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.15.4 -> 1.15.10
Date: Wed, 11 Nov 2026 15:16:04 +0000
Message-ID: <586766.patch.e0a153a6eb80@nixpkgs.nixlore.dev>
In-Reply-To: <586766@nixpkgs.nixlore.dev>
References: <586766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586766/commits/e0a153a6eb805045b51f7077263e462b129d0044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/turbohtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 5aa92da75e87..c0cd403f9476 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -29,14 +29,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.15.4";
+  version = "1.15.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-A8fo1gLxVFkbejn6zP5w8+2JG3+9zkHC0gk8Lp3/FdE=";
+    hash = "sha256-LWc0DMrK/JTsBZnDfhR54xL33fRmcIz45qAnTxAyQNA=";
   };
 
   postPatch = ''
