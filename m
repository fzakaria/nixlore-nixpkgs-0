From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcan-wrapped: add license
Date: Fri, 11 Sep 2026 03:35:11 +0000
Message-ID: <562115.patch.90438ba47781@nixpkgs.nixlore.dev>
In-Reply-To: <562115@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115/commits/90438ba4778159cc2d35cd90b0e7ac445d2a8db9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/arcan/wrapper.nix b/pkgs/by-name/ar/arcan/wrapper.nix
index 822bdd271172..6dec8ad74c5e 100644
--- a/pkgs/by-name/ar/arcan/wrapper.nix
+++ b/pkgs/by-name/ar/arcan/wrapper.nix
@@ -25,6 +25,10 @@ symlinkJoin {
         --set ARCAN_SCRIPTPATH "${placeholder "out"}/share/arcan/scripts/"
     done
   '';
+
+  meta = arcan.meta // {
+    description = arcan.meta.description;
+  };
 }
 # TODO: set ARCAN_STATEBASEPATH to $HOME/.arcan/resources/savestates/ - possibly
 # via a suitable script
