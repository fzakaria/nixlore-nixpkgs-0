From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stamp: 0-unstable-2026-08-24 -> 0-unstable-2026-09-04
Date: Tue, 08 Sep 2026 13:42:21 +0000
Message-ID: <561268.patch.765b7f677dc0@nixpkgs.nixlore.dev>
In-Reply-To: <561268@nixpkgs.nixlore.dev>
References: <561268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561268/commits/765b7f677dc020499abce859cf603485c139c02e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stamp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
index 3df8a95fffa1..153791f16c48 100644
--- a/pkgs/by-name/st/stamp/package.nix
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation {
   pname = "stamp";
-  version = "0-unstable-2026-08-24";
+  version = "0-unstable-2026-09-04";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -29,8 +29,8 @@ stdenv.mkDerivation {
     domain = "gitlab.gnome.org";
     owner = "jbrummer";
     repo = "stamp";
-    rev = "7b40424fd5e3bb97b7be0fd8be3f2b1759ccefd4";
-    hash = "sha256-1RpYMe30ymkb9iy9RwYNahsYqAxPlGrDYy3HfYn/7nM=";
+    rev = "7fe72d3493854d7329fb861c186b5dd00f735a42";
+    hash = "sha256-xob7Subh6ZgqrkFtd0X8kq0gDMWIn5P4/Jw/Nd1RPJw=";
   };
 
   dontUseCmakeConfigure = true;
