From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.904 -> 2.25.905
Date: Mon, 02 Nov 2026 04:05:00 +0000
Message-ID: <582082.patch.36b04d1e9907@nixpkgs.nixlore.dev>
In-Reply-To: <582082@nixpkgs.nixlore.dev>
References: <582082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582082/commits/36b04d1e9907d8a325f608b58e8e63a58c21b134
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 18f6af9be967..51f8059514b7 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.904";
+  version = "2.25.905";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-ihNH2C6dd0t4UMOczFUAXfL8/4lPD+eiKBdUltIX5Co=";
+    hash = "sha256-ssYn3U4p0iGAdhP7axjYjc37dH619PqN8UbHE9sL1AA=";
   };
 
   postPatch = ''
