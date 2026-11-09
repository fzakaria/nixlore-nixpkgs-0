From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openslide-python: 1.4.6 -> 1.4.7
Date: Mon, 09 Nov 2026 01:05:46 +0000
Message-ID: <585206.patch.a3c83e3f77c7@nixpkgs.nixlore.dev>
In-Reply-To: <585206@nixpkgs.nixlore.dev>
References: <585206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585206/commits/a3c83e3f77c7a7c9deef9ba38d029781e6dfa59d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openslide-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openslide-python/default.nix b/pkgs/development/python-modules/openslide-python/default.nix
index 2d358928f580..b30bdbbe0f23 100644
--- a/pkgs/development/python-modules/openslide-python/default.nix
+++ b/pkgs/development/python-modules/openslide-python/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openslide-python";
-  version = "1.4.6";
+  version = "1.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openslide";
     repo = "openslide-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uo1jcfxbx9v9vNQGnzAhO4N/QKQycMh5y4ICWstnZA0=";
+    hash = "sha256-jM7982IkSWG9my3clX8lBgkg8GLxF9f5Fc1LOFx2iCQ=";
   };
 
   postPatch = ''
