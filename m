From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop Adjective-Object
Date: Thu, 09 Oct 2025 21:59:46 +0000
Message-ID: <450465.patch.cd5c71608bd4@nixpkgs.nixlore.dev>
In-Reply-To: <450465@nixpkgs.nixlore.dev>
References: <450465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450465/commits/cd5c71608bd4a6905c411e4533ab8bf07ab86cf4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/an/ansifilter/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 862736d2ce28..3befebfd6f18 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -654,12 +654,6 @@
     githubId = 96147421;
     name = "0xperp";
   };
-  Adjective-Object = {
-    email = "mhuan13@gmail.com";
-    github = "Adjective-Object";
-    githubId = 1174858;
-    name = "Maxwell Huang-Hobbs";
-  };
   adnelson = {
     email = "ithinkican@gmail.com";
     github = "adnelson";
diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 2d490738b9d5..70bf4c82dc06 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.andre-simon.de/doku/ansifilter/en/ansifilter.html";
     license = licenses.gpl3;
-    maintainers = [ maintainers.Adjective-Object ];
+    maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
