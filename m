From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sweethome3d.application: 7.5 -> 7.6.1
Date: Fri, 30 Oct 2026 08:14:29 +0000
Message-ID: <580826.patch.3888efc8a48c@nixpkgs.nixlore.dev>
In-Reply-To: <580826@nixpkgs.nixlore.dev>
References: <580826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580826/commits/3888efc8a48c3d8ffc3ad918f6bdbb82ceb1c88d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sweethome3d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
index 976be3b8e862..0da213e0e62d 100644
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "sweethome3d";
-  version = "7.5";
+  version = "7.6.1";
 
   src = fetchzip {
     url = "mirror://sourceforge/sweethome3d/SweetHome3D-${version}-src.zip";
-    hash = "sha256-+rAhq5sFXC34AMYCcdAYZzrUa3LDy4S5Zid4DlEVvTQ=";
+    hash = "sha256-6ZPQo9ZFiUMeQKagxs2rtyi8r99Wtimt/1tqn60GwPc=";
   };
 
   patches = [
