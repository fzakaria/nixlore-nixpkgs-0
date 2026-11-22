From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] lightdm-slick-greeter: 2.2.8 -> 2.2.11
Date: Sun, 22 Nov 2026 15:05:45 +0000
Message-ID: <591760.patch.b6f450b26565@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/b6f450b2656557960a5f910a1a1baa0f0d7fc5bc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/slick-greeter/compare/2.2.8...2.2.11
---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index d1a4e860b31a..c230ba1a5cb6 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -12,7 +12,6 @@
   gtk3,
   pixman,
   libcanberra,
-  libgnomekbd,
   libx11,
   libxext,
   linkFarm,
@@ -23,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm-slick-greeter";
-  version = "2.2.8";
+  version = "2.2.11";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = finalAttrs.version;
-    hash = "sha256-2I6gVphIVkZqYDog9ckRUmn2Q3wErIeQFpzeuz1lFag=";
+    hash = "sha256-0dyDT+Y8FkBeBPYbY3buF9xhE59GmXZ6C49tuXNf8Tw=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     pixman
     libcanberra
-    libgnomekbd # needed by XApp.KbdLayoutController
     libx11
     libxext
   ];
