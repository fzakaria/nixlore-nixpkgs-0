From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: drop chrpinedo
Date: Mon, 01 Sep 2025 07:25:59 +0000
Message-ID: <439095.patch.b04e603de3d7@nixpkgs.nixlore.dev>
In-Reply-To: <439095@nixpkgs.nixlore.dev>
References: <439095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439095/commits/b04e603de3d75495a611c75f7508ba3baf3a2107
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub account doesn't exist anymore.

(cherry picked from commit bfb483e7a72c437097311fc22e3aa8895f27e13b)
---
 maintainers/maintainer-list.nix                     | 5 -----
 pkgs/development/python-modules/curlify/default.nix | 1 -
 pkgs/tools/misc/pricehist/default.nix               | 1 -
 3 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6933c1bfb0f4..e165bd676cbd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4537,11 +4537,6 @@
     githubId = 2245737;
     name = "Christopher Mark Poole";
   };
-  chrpinedo = {
-    github = "chrpinedo";
-    githubId = 2324630;
-    name = "Christian Pinedo";
-  };
   chuahou = {
     email = "human+github@chuahou.dev";
     github = "chuahou";
diff --git a/pkgs/development/python-modules/curlify/default.nix b/pkgs/development/python-modules/curlify/default.nix
index 8dfec8890269..7e1500b72d37 100644
--- a/pkgs/development/python-modules/curlify/default.nix
+++ b/pkgs/development/python-modules/curlify/default.nix
@@ -23,6 +23,5 @@ buildPythonPackage {
     description = "Convert python requests request object to cURL command";
     homepage = "https://github.com/ofw/curlify";
     license = licenses.mit;
-    maintainers = with maintainers; [ chrpinedo ];
   };
 }
diff --git a/pkgs/tools/misc/pricehist/default.nix b/pkgs/tools/misc/pricehist/default.nix
index cf5eb82a00ec..ffa4760ec903 100644
--- a/pkgs/tools/misc/pricehist/default.nix
+++ b/pkgs/tools/misc/pricehist/default.nix
@@ -46,6 +46,5 @@ buildPythonApplication rec {
     homepage = "https://gitlab.com/chrisberkhout/pricehist";
     license = licenses.mit;
     mainProgram = "pricehist";
-    maintainers = with maintainers; [ chrpinedo ];
   };
 }
