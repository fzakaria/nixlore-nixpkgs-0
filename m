From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gtklock: use lines type for programs.gtklock.style option
Date: Tue, 23 Sep 2025 16:39:37 +0000
Message-ID: <445580.patch.b30c6d080072@nixpkgs.nixlore.dev>
In-Reply-To: <445580@nixpkgs.nixlore.dev>
References: <445580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445580/commits/b30c6d08007238340beeb28907d843c843c32295
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows for merging of definitions
---
 nixos/modules/programs/wayland/gtklock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
index a3cef937ca83..e1162ad99a64 100644
--- a/nixos/modules/programs/wayland/gtklock.nix
+++ b/nixos/modules/programs/wayland/gtklock.nix
@@ -39,7 +39,7 @@ in
     };
 
     style = mkOption {
-      type = with types; nullOr str;
+      type = with types; nullOr lines;
       default = null;
       description = ''
         CSS Stylesheet for gtklock.
