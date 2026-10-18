From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-ldap3-login: 1.0.2 -> 1.1.0
Date: Sun, 18 Oct 2026 05:48:01 +0000
Message-ID: <575494.patch.5bbbbc72ac59@nixpkgs.nixlore.dev>
In-Reply-To: <575494@nixpkgs.nixlore.dev>
References: <575494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575494/commits/5bbbbc72ac59e54a0d32bc7c8f367d538a42abd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-ldap3-login/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-ldap3-login/default.nix b/pkgs/development/python-modules/flask-ldap3-login/default.nix
index ebbf0ed81167..8562a54af000 100644
--- a/pkgs/development/python-modules/flask-ldap3-login/default.nix
+++ b/pkgs/development/python-modules/flask-ldap3-login/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "flask-ldap3-login";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "nickw444";
     repo = "flask-ldap3-login";
     tag = version;
-    hash = "sha256-bWu+hCVnNRSWvXgB2pAcCdhXJQEg3mZeAfZgxUqVOkY=";
+    hash = "sha256-NqMZC9JAUH6uheLEkcH+ZX3IV6gUEygrUdTIFVy+JUE=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
