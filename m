From: "Mathias Sven" <mathiassven2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: use wrapGAppsHook3
Date: Fri, 03 Jul 2026 13:31:47 +0000
Message-ID: <538121.patch.b6f223dfc7d2@nixpkgs.nixlore.dev>
In-Reply-To: <538121@nixpkgs.nixlore.dev>
References: <538121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538121/commits/b6f223dfc7d2055ca69e32e421cb3fb9bc5351c0
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index a49e95b8b1a1..a4a1ecfc074a 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   dpkg,
   autoPatchelfHook,
+  wrapGAppsHook3,
   cairo,
   gdk-pixbuf,
   webkitgtk_4_1,
@@ -22,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
