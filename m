From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgs/by-name/za/zagel: format with treefmt style
Date: Wed, 25 Feb 2026 04:23:23 +0000
Message-ID: <493906.patch.ceaf8d44bc33@nixpkgs.nixlore.dev>
In-Reply-To: <493906@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906/commits/ceaf8d44bc333f722d2f0de1abe649b98ad9224b
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zagel/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
index f03a9ce93f2f..1ed5ea9afdb1 100644
--- a/pkgs/by-name/za/zagel/package.nix
+++ b/pkgs/by-name/za/zagel/package.nix
@@ -28,18 +28,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [
-      libx11
-      libxcb
-      libxcursor
-      libxi
-      libxinerama
-      libxkbcommon
-      libxrandr
-      wayland
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+  buildInputs = [
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    wayland
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
 
   meta = {
     description = "Desktop REST workbench with .http/.env collections and persisted state.";
