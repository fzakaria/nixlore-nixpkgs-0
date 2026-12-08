From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vfblib: 0.12.3 -> 0.12.4
Date: Tue, 08 Dec 2026 17:52:35 +0000
Message-ID: <599506.patch.e697fcf9152f@nixpkgs.nixlore.dev>
In-Reply-To: <599506@nixpkgs.nixlore.dev>
References: <599506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599506/commits/e697fcf9152f9f12bc3395a0367cbcd231777486
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index 4d45cbf82b63..22ba72d7abb8 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage rec {
   pname = "vfblib";
-  version = "0.12.3";
+  version = "0.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LucasFonts";
     repo = "vfbLib";
     tag = "v${version}";
-    hash = "sha256-/jPck5hfEXOcYWsatmoQYHBKQLSH4Efw3NMOQuv9ppw=";
+    hash = "sha256-NgOYdq2aSGNbH1Rm0cpUSuDW3eCMPlTCtR3UA1osAHo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13.7,<0.14" "uv_build"
+      --replace-fail "uv_build>=0.13.12,<0.14" "uv_build"
   '';
 
   build-system = [
