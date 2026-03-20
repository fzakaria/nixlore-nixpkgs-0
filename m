From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oathkeeper: 25.4.0 -> 26.2.0
Date: Fri, 20 Mar 2026 19:58:06 +0000
Message-ID: <501734.patch.c7faf581127b@nixpkgs.nixlore.dev>
In-Reply-To: <501734@nixpkgs.nixlore.dev>
References: <501734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501734/commits/c7faf581127bb66bbb73e480974f30233709f5d3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/ory/oathkeeper/releases/tag/v26.2.0
* diff: https://github.com/ory/oathkeeper/compare/v25.4.0...v26.2.0
---
 pkgs/by-name/oa/oathkeeper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
index 65493b2c262e..ef923bc2f4ca 100644
--- a/pkgs/by-name/oa/oathkeeper/package.nix
+++ b/pkgs/by-name/oa/oathkeeper/package.nix
@@ -5,8 +5,8 @@
 }:
 let
   pname = "oathkeeper";
-  version = "25.4.0";
-  commit = "2020997ed914fbc8c4b048effbe28841c34ac23d";
+  version = "26.2.0";
+  commit = "c84dbe07ecbf6f10154f04ec49b137a115155289";
 in
 buildGoModule {
   inherit pname version commit;
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "ory";
     repo = "oathkeeper";
     rev = "v${version}";
-    hash = "sha256-J+76oQbm/CulzfJOhXVzlXWNtpl7PaEJPM96p1ko3Cg=";
+    hash = "sha256-Dux9g5AWnbj9kXoIogVneOYywgg9TnyXqP41YT/1C8k=";
   };
 
-  vendorHash = "sha256-YNpWjDOcjELCpNcxmd8eatMvPUTHos52yvDg4jsHAQk=";
+  vendorHash = "sha256-/Qgdes8EAxP9FDKbahQdCpAD7PSe4iCkUvL1+poqaWc=";
 
   tags = [
     "sqlite"
