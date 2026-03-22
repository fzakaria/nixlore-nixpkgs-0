From: "Sim-hu" <gisa0142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amtterm: fix broken homepage link
Date: Sun, 22 Mar 2026 11:34:54 +0000
Message-ID: <502180.patch.2c889f2a8d16@nixpkgs.nixlore.dev>
In-Reply-To: <502180@nixpkgs.nixlore.dev>
References: <502180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502180/commits/2c889f2a8d163d6d927efd3004481029aee151d5
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous homepage at kraxel.org/cgit/amtterm/ returns a 404. The
package source is already fetched from GitHub, so updated the homepage
to match.
---
 pkgs/by-name/am/amtterm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amtterm/package.nix b/pkgs/by-name/am/amtterm/package.nix
index 8e90685b40c3..dd3b15d92bf7 100644
--- a/pkgs/by-name/am/amtterm/package.nix
+++ b/pkgs/by-name/am/amtterm/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Intel AMT® SoL client + tools";
-    homepage = "https://www.kraxel.org/cgit/amtterm/";
+    homepage = "https://github.com/kraxel/amtterm";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
