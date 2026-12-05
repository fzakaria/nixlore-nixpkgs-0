From: "Kayque Pereira" <114672278+kaypes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-workbench: 8.0.46 -> 8.0.47
Date: Sat, 05 Dec 2026 14:15:52 +0000
Message-ID: <597945.patch.2f078a14b256@nixpkgs.nixlore.dev>
In-Reply-To: <597945@nixpkgs.nixlore.dev>
References: <597945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597945/commits/2f078a14b25696b4eabcbc8d37cb327e02c69092
X-GitHub-Login: kaypes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.mysql.com/doc/relnotes/workbench/en/news-8-0-47.html
Assisted-by: OpenAI Codex (GPT-6)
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
