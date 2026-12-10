From: "Kayque Pereira" <114672278+kaypes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql-workbench: 8.0.46 -> 8.0.47
Date: Thu, 10 Dec 2026 16:23:07 +0000
Message-ID: <600399.patch.2b9610182d95@nixpkgs.nixlore.dev>
In-Reply-To: <600399@nixpkgs.nixlore.dev>
References: <600399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600399/commits/2b9610182d956b888843cfd975b7c4cc7b741a58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.mysql.com/doc/relnotes/workbench/en/news-8-0-47.html
(cherry picked from commit 4bc0d89ba328fa870830e657e6c9173624caf874)
---
 pkgs/by-name/my/mysql-workbench/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index 93a27f11efe9..82de31a97c50 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -57,11 +57,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql-workbench";
-  version = "8.0.46";
+  version = "8.0.47";
 
   src = fetchurl {
     url = "https://cdn.mysql.com/Downloads/MySQLGUITools/mysql-workbench-community-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-sP7GYSagPpcBhmdCynvQsxJexe54Bgu6RI7apCSb9TE=";
+    hash = "sha256-xOlinW0pNV7vdUZ+Gv3Ei9cobLQyIl+K+Xgz60truJY=";
   };
 
   patches = [
