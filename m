From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.13 -> 2.0.16
Date: Thu, 19 Nov 2026 08:24:38 +0000
Message-ID: <590277.patch.ffcd2b0aa91d@nixpkgs.nixlore.dev>
In-Reply-To: <590277@nixpkgs.nixlore.dev>
References: <590277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590277/commits/ffcd2b0aa91d9bc91eecaee642d14e622390f66d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 9371a85d6477..34a8f7723ead 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.13";
+  version = "2.0.16";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ntih3sFIbogai4tlG6YPla1nlgzxDbhGIkk0sYg5LD4=";
+    hash = "sha256-BPfQVlqAXaQJwkMe+P+8FLw94gxkmlD7gxU+plUYcU4=";
   };
 
   nativeBuildInputs = [
