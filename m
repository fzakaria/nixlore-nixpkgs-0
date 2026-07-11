From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-reverse-proxy-file: use lib.licenses.ogluk30
Date: Sat, 11 Jul 2026 11:53:46 +0000
Message-ID: <540724.patch.253475c406c1@nixpkgs.nixlore.dev>
In-Reply-To: <540724@nixpkgs.nixlore.dev>
References: <540724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540724/commits/253475c406c1b845bf89c8d6b8781a23d0e2dba9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-reverse-proxy-fix/default.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix b/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix
index 295937b46dda..d20057069112 100644
--- a/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix
+++ b/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix
@@ -38,9 +38,6 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     homepage = "https://github.com/antarctica/flask-reverse-proxy-fix";
 
-    license = {
-      fullName = "Open Government Licence";
-      url = "http://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/";
-    };
+    license = lib.licenses.ogluk30;
   };
 }
