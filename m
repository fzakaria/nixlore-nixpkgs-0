From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop y0no
Date: Tue, 23 Sep 2025 09:16:06 +0000
Message-ID: <445469.patch.9e098a4ddad4@nixpkgs.nixlore.dev>
In-Reply-To: <445469@nixpkgs.nixlore.dev>
References: <445469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445469/commits/9e098a4ddad4a0b24dcf625a562d3cc57125f8e0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018.
---
 maintainers/maintainer-list.nix                         | 6 ------
 pkgs/by-name/be/bettercap/package.nix                   | 1 -
 pkgs/development/python-modules/ajpy/default.nix        | 1 -
 pkgs/development/python-modules/cx-oracle/default.nix   | 1 -
 pkgs/development/python-modules/ipy/default.nix         | 1 -
 pkgs/development/python-modules/mysqlclient/default.nix | 1 -
 pkgs/development/python-modules/patator/default.nix     | 1 -
 7 files changed, 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09ca05897dba..97399c5981d6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28266,12 +28266,6 @@
     githubId = 5121426;
     name = "Albert Safin";
   };
-  y0no = {
-    email = "y0no@y0no.fr";
-    github = "y0no";
-    githubId = 2242427;
-    name = "Yoann Ono";
-  };
   yah = {
     email = "yah@singularpoint.cc";
     github = "wangxiaoerYah";
diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
index 6b0e6a2462b3..3f3fdfa33038 100644
--- a/pkgs/by-name/be/bettercap/package.nix
+++ b/pkgs/by-name/be/bettercap/package.nix
@@ -44,7 +44,6 @@ buildGoModule rec {
     '';
     homepage = "https://www.bettercap.org/";
     license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ y0no ];
     mainProgram = "bettercap";
     # Broken on darwin for Go toolchain > 1.22, with error:
     # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
diff --git a/pkgs/development/python-modules/ajpy/default.nix b/pkgs/development/python-modules/ajpy/default.nix
index e8db62267dbe..b99bda50c601 100644
--- a/pkgs/development/python-modules/ajpy/default.nix
+++ b/pkgs/development/python-modules/ajpy/default.nix
@@ -21,6 +21,5 @@ buildPythonPackage rec {
     description = "AJP package crafting library";
     homepage = "https://github.com/hypn0s/AJPy/";
     license = licenses.lgpl2;
-    maintainers = with maintainers; [ y0no ];
   };
 }
diff --git a/pkgs/development/python-modules/cx-oracle/default.nix b/pkgs/development/python-modules/cx-oracle/default.nix
index def0ce75fac9..4adcbfe92f12 100644
--- a/pkgs/development/python-modules/cx-oracle/default.nix
+++ b/pkgs/development/python-modules/cx-oracle/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     description = "Python interface to Oracle";
     homepage = "https://oracle.github.io/python-cx_Oracle";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ y0no ];
   };
 }
diff --git a/pkgs/development/python-modules/ipy/default.nix b/pkgs/development/python-modules/ipy/default.nix
index 5a5876b8b2be..70617033394a 100644
--- a/pkgs/development/python-modules/ipy/default.nix
+++ b/pkgs/development/python-modules/ipy/default.nix
@@ -27,6 +27,5 @@ buildPythonPackage rec {
     description = "Class and tools for handling of IPv4 and IPv6 addresses and networks";
     homepage = "https://github.com/autocracy/python-ipy";
     license = licenses.bsdOriginal;
-    maintainers = with maintainers; [ y0no ];
   };
 }
diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index cf75ff57f487..9421d73d43ee 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -27,6 +27,5 @@ buildPythonPackage rec {
     description = "Python interface to MySQL";
     homepage = "https://github.com/PyMySQL/mysqlclient-python";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ y0no ];
   };
 }
diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
index b944a61c3586..bf68ba363a43 100644
--- a/pkgs/development/python-modules/patator/default.nix
+++ b/pkgs/development/python-modules/patator/default.nix
@@ -60,7 +60,6 @@ buildPythonPackage rec {
     description = "Multi-purpose brute-forcer";
     homepage = "https://github.com/lanjelot/patator";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ y0no ];
     # Still uses cx-oracle which is broken and was replaced by oracledb
     # https://github.com/lanjelot/patator/issues/234
     broken = true;
