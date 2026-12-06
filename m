From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybraendstofpriser: 2.4.0 -> 2.5.0
Date: Sun, 06 Dec 2026 18:05:57 +0000
Message-ID: <598399.patch.f2843f3668aa@nixpkgs.nixlore.dev>
In-Reply-To: <598399@nixpkgs.nixlore.dev>
References: <598399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598399/commits/f2843f3668aab327c010bce689ba9b86e7d942d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pybraendstofpriser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
index aabb54e94eef..387b9ef0a11a 100644
--- a/pkgs/development/python-modules/pybraendstofpriser/default.nix
+++ b/pkgs/development/python-modules/pybraendstofpriser/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybraendstofpriser";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pybraendstofpriser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o3GeIOixPowxM0lCO914g8JYPQyT8OHlIfBq4YBS2Kw=";
+    hash = "sha256-b9TEl0IxhHxsQdF2UReYVC4Z7KFWbWqwcsILyvlyG3M=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
