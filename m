From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.trsfile: move env variable into env for structuredAttrs
Date: Mon, 08 Jun 2026 16:34:52 +0000
Message-ID: <529594.patch.9361dadbbfe8@nixpkgs.nixlore.dev>
In-Reply-To: <529594@nixpkgs.nixlore.dev>
References: <529594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529594/commits/9361dadbbfe817bbfbb4cf5cfe6f1011c6d553c7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trsfile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trsfile/default.nix b/pkgs/development/python-modules/trsfile/default.nix
index ccfb61c7695b..8806087725b9 100644
--- a/pkgs/development/python-modules/trsfile/default.nix
+++ b/pkgs/development/python-modules/trsfile/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   pyproject = true;
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   build-system = [
     setuptools
