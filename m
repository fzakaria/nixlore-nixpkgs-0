From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ballerbug: 1.2.0 -> 1.2.3
Date: Sun, 12 Oct 2025 22:14:05 +0000
Message-ID: <451481.patch.4d353ebade5b@nixpkgs.nixlore.dev>
In-Reply-To: <451481@nixpkgs.nixlore.dev>
References: <451481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451481/commits/4d353ebade5b31bab6851ec389da97a427544b78
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/ballerburg/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/ballerburg/package.nix b/pkgs/by-name/ba/ballerburg/package.nix
index 67a6d9e1a825..b6672185b6dc 100644
--- a/pkgs/by-name/ba/ballerburg/package.nix
+++ b/pkgs/by-name/ba/ballerburg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchgit,
   cmake,
   SDL,
   makeDesktopItem,
@@ -19,11 +20,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ballerburg";
-  version = "1.2.0";
+  version = "1.2.3";
 
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/baller/ballerburg-${version}.tar.gz";
-    sha256 = "sha256-BiX0shPBGA8sshee8rxs41x+mdsrJzBqhpDDic6sYwA=";
+  src = fetchgit {
+    url = "https://framagit.org/baller/ballerburg.git";
+    tag = "v${version}";
+    hash = "sha256-4rO7ixLE+EV6zd0EryHU6QZeVoa6N4fvxwoJWa0aO70=";
   };
 
   nativeBuildInputs = [
