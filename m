From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimpPlugins: fix various versions
Date: Tue, 08 Sep 2026 02:06:57 +0000
Message-ID: <561125.patch.50f9cd5a5483@nixpkgs.nixlore.dev>
In-Reply-To: <561125@nixpkgs.nixlore.dev>
References: <561125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561125/commits/50f9cd5a54834709bf602e7828c682b2aa8e56c3
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index a2decfce52cd..7d097639d704 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -152,7 +152,7 @@ lib.makeScope pkgs.newScope (
 
     farbfeld = pluginDerivation {
       pname = "farbfeld";
-      version = "unstable-2019-08-12";
+      version = "0-unstable-2019-08-12";
 
       src = fetchFromGitHub {
         owner = "ids1024";
@@ -249,7 +249,7 @@ lib.makeScope pkgs.newScope (
 
     texturize = pluginDerivation {
       pname = "texturize";
-      version = "2.2+unstable=2021-12-03";
+      version = "2.2-unstable-2021-12-03";
       src = fetchFromGitHub {
         owner = "lmanul";
         repo = "gimp-texturize";
@@ -332,7 +332,7 @@ lib.makeScope pkgs.newScope (
     };
 
     gimplensfun = pluginDerivation {
-      version = "unstable-2018-10-21";
+      version = "0.2.4-unstable-2018-10-21";
       pname = "gimplensfun";
 
       src = fetchFromGitHub {
