From: "fmotzet" <felix.motzet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] changed swww to awww in hyprpanel dependencies
Date: Thu, 08 Jan 2026 11:55:05 +0000
Message-ID: <478051.patch.d355b26ccca9@nixpkgs.nixlore.dev>
In-Reply-To: <478051@nixpkgs.nixlore.dev>
References: <478051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478051/commits/d355b26ccca9d9e62b68c2a83244cd17a8e881b5
X-GitHub-Login: fmotzet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpanel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
index bba56e90c55e..ab0aea0f84df 100644
--- a/pkgs/by-name/hy/hyprpanel/package.nix
+++ b/pkgs/by-name/hy/hyprpanel/package.nix
@@ -27,7 +27,7 @@
   python3,
   pywal,
   stdenv,
-  swww,
+  awww,
   upower,
   wireplumber,
   wl-clipboard,
@@ -80,7 +80,7 @@ ags.bundle {
     matugen
     networkmanager
     pywal
-    swww
+    awww
     upower
     wireplumber
     wl-clipboard
