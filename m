From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome2: fix short path literal
Date: Tue, 24 Mar 2026 22:09:08 +0000
Message-ID: <503179.patch.9ec2535788bd@nixpkgs.nixlore.dev>
In-Reply-To: <503179@nixpkgs.nixlore.dev>
References: <503179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503179/commits/9ec2535788bd5964402f5daa688c45a38296789b
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index beee752e136d..44aee4313b74 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -25,7 +25,7 @@ lib.makeScope pkgs.newScope (
     libgnomecanvas = callPackage ./platform/libgnomecanvas { };
 
     # for git-head builds
-    gnome-common = callPackage platform/gnome-common { };
+    gnome-common = callPackage ./platform/gnome-common { };
 
     gnome_mime_data = callPackage ./platform/gnome-mime-data { };
 
