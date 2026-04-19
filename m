From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop spalf
Date: Sun, 19 Apr 2026 13:15:40 +0000
Message-ID: <511391.patch.df89b46d3928@nixpkgs.nixlore.dev>
In-Reply-To: <511391@nixpkgs.nixlore.dev>
References: <511391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511391/commits/df89b46d392876efe3f0d0e8c9d9118b617b15fe
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/lo/localproxy/package.nix | 2 +-
 pkgs/by-name/mq/mqtt_cpp/package.nix   | 2 +-
 pkgs/by-name/nu/numcpp/package.nix     | 2 +-
 4 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 787280f1b699..6eacb54f2496 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25744,12 +25744,6 @@
     githubId = 44814450;
     name = "spaghetti-stack";
   };
-  spalf = {
-    email = "tom@tombarrett.xyz";
-    name = "tom barrett";
-    github = "70m6";
-    githubId = 105207964;
-  };
   spease = {
     email = "peasteven@gmail.com";
     github = "spease";
diff --git a/pkgs/by-name/lo/localproxy/package.nix b/pkgs/by-name/lo/localproxy/package.nix
index bcc43899c26c..8a914802831f 100644
--- a/pkgs/by-name/lo/localproxy/package.nix
+++ b/pkgs/by-name/lo/localproxy/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "AWS IoT Secure Tunneling Local Proxy Reference Implementation C++";
     homepage = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ spalf ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "localproxy";
   };
diff --git a/pkgs/by-name/mq/mqtt_cpp/package.nix b/pkgs/by-name/mq/mqtt_cpp/package.nix
index 4503f2bd962a..52a3385f7485 100644
--- a/pkgs/by-name/mq/mqtt_cpp/package.nix
+++ b/pkgs/by-name/mq/mqtt_cpp/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "MQTT client/server for C++14 based on Boost.Asio";
     homepage = "https://github.com/redboltz/mqtt_cpp";
     license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ spalf ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/nu/numcpp/package.nix b/pkgs/by-name/nu/numcpp/package.nix
index 796ff7710292..d02b87e05f75 100644
--- a/pkgs/by-name/nu/numcpp/package.nix
+++ b/pkgs/by-name/nu/numcpp/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Templatized Header Only C++ Implementation of the Python NumPy Library";
     homepage = "https://github.com/dpilger26/NumCpp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ spalf ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
