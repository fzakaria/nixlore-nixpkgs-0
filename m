From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlgreet: 0.5.0 -> 77261f8e8c40045b0eb83b679e2d5288bdc03ab4
Date: Thu, 19 Nov 2026 05:49:51 +0000
Message-ID: <590234.patch.16bfbe66fe10@nixpkgs.nixlore.dev>
In-Reply-To: <590234@nixpkgs.nixlore.dev>
References: <590234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590234/commits/16bfbe66fe106c1268cc952cb69345fbac64f14e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlgreet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlgreet/package.nix b/pkgs/by-name/wl/wlgreet/package.nix
index 71cca52b2877..a67e47fb6d44 100644
--- a/pkgs/by-name/wl/wlgreet/package.nix
+++ b/pkgs/by-name/wl/wlgreet/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlgreet";
-  version = "0.5.0";
+  version = "77261f8e8c40045b0eb83b679e2d5288bdc03ab4";
 
   src = fetchFromSourcehut {
     owner = "~kennylevinsen";
     repo = "wlgreet";
     rev = finalAttrs.version;
-    hash = "sha256-TQTHFBOTxtSuzrAG4cjZ9oirl80xc0rPdYeLJ0t39DQ=";
+    hash = "sha256-hAn3zu1G8H5qgfkzSQUo/RcQPuwoEoAD6etHnlxhDrc=";
   };
 
-  cargoHash = "sha256-ITo9qvcT5aOybWLV7kn9BZbux6uxx1RwRGWCGQYdZ2I=";
+  cargoHash = "sha256-YpSdlhyndPir2hnOEtmTiclc3fWMewjxbEH5Hzyhg7k=";
 
   nativeBuildInputs = [ autoPatchelfHook ];
   buildInputs = [ gcc-unwrapped ];
