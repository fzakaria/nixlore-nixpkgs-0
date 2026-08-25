From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioaquarite: 0.6.1 -> 0.8.0
Date: Tue, 25 Aug 2026 11:23:47 +0000
Message-ID: <556374.patch.1dd150bcf97b@nixpkgs.nixlore.dev>
In-Reply-To: <556374@nixpkgs.nixlore.dev>
References: <556374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556374/commits/1dd150bcf97b84147db6d343d7479501aaa93c9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioaquarite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioaquarite/default.nix b/pkgs/development/python-modules/aioaquarite/default.nix
index 0321f73919d4..2cc6b39a8b19 100644
--- a/pkgs/development/python-modules/aioaquarite/default.nix
+++ b/pkgs/development/python-modules/aioaquarite/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioaquarite";
-  version = "0.6.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdebrus";
     repo = "aioaquarite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pf/a0W1Ix/3Cd6dMUvHqb6DwT56PvtSf/GpicrL8y1A=";
+    hash = "sha256-DHVuDLbRK+zz0nsMCRM70bZ4f/oVZ19XzfRnBoKXuuo=";
   };
 
   build-system = [ setuptools ];
