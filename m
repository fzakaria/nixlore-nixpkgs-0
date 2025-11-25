From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] maintainers: drop ferrine
Date: Tue, 25 Nov 2025 18:48:15 +0000
Message-ID: <465018.patch.7353f9979f6d@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/7353f9979f6d5050ea37432b61d42cabbb0eac22
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not reacting to maintainer pings, not part of the nixpkgs-maintainers
team.

Did not react to
https://github.com/NixOS/nixpkgs/pull/450683#issuecomment-3415978893.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/development/python-modules/mlx-lm/default.nix          | 1 -
 pkgs/development/python-modules/onnxslim/default.nix        | 1 -
 pkgs/development/python-modules/pymc/default.nix            | 1 -
 pkgs/development/python-modules/pytensor/default.nix        | 1 -
 .../custom-components/yandex-station/package.nix            | 1 -
 6 files changed, 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index db1237d48a61..f99b17a4a560 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8536,12 +8536,6 @@
     githubId = 5198058;
     name = "Udo Sauer";
   };
-  ferrine = {
-    email = "justferres@yandex.ru";
-    github = "ferrine";
-    githubId = 11705326;
-    name = "Max Kochurov";
-  };
   fettgoenner = {
     email = "paulmatti@protonmail.com";
     github = "fettgoenner";
diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index ff926ff5305e..395c92a70145 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -82,6 +82,5 @@ buildPythonPackage rec {
     platforms = [
       "aarch64-darwin"
     ];
-    maintainers = with lib.maintainers; [ ferrine ];
   };
 }
diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
index a231ec0254e7..28eba0d1bb28 100644
--- a/pkgs/development/python-modules/onnxslim/default.nix
+++ b/pkgs/development/python-modules/onnxslim/default.nix
@@ -45,6 +45,5 @@ buildPythonPackage rec {
     description = "Toolkit to Help Optimize Onnx Model";
     homepage = "https://pypi.org/project/onnxslim/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ferrine ];
   };
 }
diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 519b7fe40d5e..a017f9320c59 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -63,7 +63,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       nidabdella
-      ferrine
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index d49dcbc7f087..40134295ee7a 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -177,7 +177,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       bcdarwin
-      ferrine
     ];
   };
 }
diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 1b7dfe28a073..98eba39d5384 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -43,6 +43,5 @@ buildHomeAssistantComponent rec {
     description = "Controlling Yandex.Station and other smart home devices with Alice from Home Assistant";
     homepage = "https://github.com/AlexxIT/YandexStation";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ferrine ];
   };
 }
