From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xstatic-font-awesome: fix homepage
Date: Mon, 10 Aug 2026 01:37:15 +0000
Message-ID: <550969.patch.3d42d5bd6aaf@nixpkgs.nixlore.dev>
In-Reply-To: <550969@nixpkgs.nixlore.dev>
References: <550969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550969/commits/3d42d5bd6aaf9d2376a89ebba36a0017795c644f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/xstatic-font-awesome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
index 93fbe8c1b45c..ff133d37ae9c 100644
--- a/pkgs/development/python-modules/xstatic-font-awesome/default.nix
+++ b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = "https://github.com/python-xstatic/font-awesome";
+    homepage = "https://github.com/xstatic-py/xstatic-font-awesome";
     description = "Font Awesome packaged for python";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ aither64 ];
