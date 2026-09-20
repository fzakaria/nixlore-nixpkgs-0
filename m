From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-build-cmake: 0.5.1 -> 0.6.0a4
Date: Sun, 20 Sep 2026 16:17:11 +0000
Message-ID: <565280.patch.299534fed94b@nixpkgs.nixlore.dev>
In-Reply-To: <565280@nixpkgs.nixlore.dev>
References: <565280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565280/commits/299534fed94b533996f28df35571c9ccfad72c8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-build-cmake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-build-cmake/default.nix b/pkgs/development/python-modules/py-build-cmake/default.nix
index cf83288f211f..6b1d194de35d 100644
--- a/pkgs/development/python-modules/py-build-cmake/default.nix
+++ b/pkgs/development/python-modules/py-build-cmake/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-build-cmake";
-  version = "0.5.1";
+  version = "0.6.0a4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tttapa";
     repo = "py-build-cmake";
     tag = finalAttrs.version;
-    hash = "sha256-Dhrj0REtZJKXA6dufgXyuGReMyhd5sU9ExKCZbZavrE=";
+    hash = "sha256-ze4BwK/6SHuRZqBBOsiXCv+cZgUpUjpffp2i1Mmbqqw=";
   };
 
   postPatch = ''
