From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.github3-py: 4.0.1-unstable-2026-04-22 -> 4.0.1
Date: Wed, 29 Jul 2026 10:45:17 +0000
Message-ID: <547048.patch.e0bcc742969f@nixpkgs.nixlore.dev>
In-Reply-To: <547048@nixpkgs.nixlore.dev>
References: <547048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547048/commits/e0bcc742969f5644efc4891ec1ff5f9a08512410
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/github3-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/github3-py/default.nix b/pkgs/development/python-modules/github3-py/default.nix
index 109f46cba9ae..279219bf44e2 100644
--- a/pkgs/development/python-modules/github3-py/default.nix
+++ b/pkgs/development/python-modules/github3-py/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "github3-py";
-  version = "4.0.1-unstable-2026-04-22";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
