From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.16 -> 2.0.18
Date: Mon, 30 Nov 2026 14:09:35 +0000
Message-ID: <595578.patch.de2e49dbdd19@nixpkgs.nixlore.dev>
In-Reply-To: <595578@nixpkgs.nixlore.dev>
References: <595578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595578/commits/de2e49dbdd19703c628504642247ab608fdb3ec2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 34a8f7723ead..42faf7967d4f 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.16";
+  version = "2.0.18";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BPfQVlqAXaQJwkMe+P+8FLw94gxkmlD7gxU+plUYcU4=";
+    hash = "sha256-AgjzaFWfIEjgT35M8jMkW/fD+WsB/lHM9h3rwzLYce8=";
   };
 
   nativeBuildInputs = [
