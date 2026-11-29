From: "Gruvery.Systems" <dg@gruvery.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.keyboard-layout-osd: add co-maintainer
Date: Sun, 29 Nov 2026 14:10:46 +0000
Message-ID: <595049.patch.5d4c0cf9a759@nixpkgs.nixlore.dev>
In-Reply-To: <595049@nixpkgs.nixlore.dev>
References: <595049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595049/commits/5d4c0cf9a7595e320967be75d795689030fe476d
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index da0c2d70ffce..b70f792d599c 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -168,6 +168,12 @@ lib.trivial.pipe super [
     ];
   }))
 
+  (patchExtension "keyboard-layout-osd@gruvery.systems" (old: {
+    meta = old.meta // {
+      maintainers = old.meta.maintainers ++ [ lib.maintainers.gruvery-systems ];
+    };
+  }))
+
   (patchExtension "lunarcal@ailin.nemui" (
     old:
     let
