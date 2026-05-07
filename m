From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alice: lowercase pname, small cleanup
Date: Thu, 07 May 2026 19:37:09 +0000
Message-ID: <517793.patch.3e4f42ed1dbd@nixpkgs.nixlore.dev>
In-Reply-To: <517793@nixpkgs.nixlore.dev>
References: <517793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517793/commits/3e4f42ed1dbd27bd17fc1910e30e546842eb17ee
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alice/package.nix b/pkgs/by-name/al/alice/package.nix
index 72f5dd246242..822ba52f8f6b 100644
--- a/pkgs/by-name/al/alice/package.nix
+++ b/pkgs/by-name/al/alice/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "Alice";
+  pname = "alice";
   version = "2.003";
 
   outputs = [
@@ -15,9 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchzip {
-    url =
-      with finalAttrs;
-      "https://github.com/cyrealtype/${pname}/releases/download/v${version}/${pname}-v${version}.zip";
+    url = "https://github.com/cyrealtype/Alice/releases/download/v${finalAttrs.version}/Alice-v${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-p+tE3DECfJyBIPyafGZ8jDYQ1lPb+iAnEwLyaUy7DW0=";
   };
