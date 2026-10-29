From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.authlib: update gh org
Date: Thu, 29 Oct 2026 01:01:14 +0000
Message-ID: <580329.patch.e1808a24f63a@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/e1808a24f63a5920fb7ce82fd478505d7d7df454
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has moved to authlib/authlib for a while.

(cherry picked from commit 3e50230c19afa4d4155744976db80cda7a96a948)
---
 pkgs/development/python-modules/authlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index a0dee56e3a0b..844681d51ddc 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "lepture";
+    owner = "authlib";
     repo = "authlib";
     tag = "v${finalAttrs.version}";
     hash = "sha256-/RfE5RKzQnZRe+V3ZTBu+890tV1Ybcd8SnazKMG0jQc=";
@@ -88,8 +88,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library for building OAuth and OpenID Connect servers";
-    homepage = "https://github.com/lepture/authlib";
-    changelog = "https://github.com/lepture/authlib/blob/${finalAttrs.src.tag}/docs/upgrades/changelog.rst";
+    homepage = "https://github.com/authlib/authlib";
+    changelog = "https://github.com/authlib/authlib/blob/${finalAttrs.src.tag}/docs/upgrades/changelog.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ flokli ];
   };
