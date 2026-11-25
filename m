From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lightdm-slick-greeter: 2.2.11 -> 2.2.12
Date: Wed, 25 Nov 2026 13:00:31 +0000
Message-ID: <593056.patch.3a20045735eb@nixpkgs.nixlore.dev>
In-Reply-To: <593056@nixpkgs.nixlore.dev>
References: <593056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593056/commits/3a20045735ebbb539c80337f4bd609448e60bd70
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/slick-greeter/compare/2.2.11...2.2.12
---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index c230ba1a5cb6..89eeac79c8d6 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm-slick-greeter";
-  version = "2.2.11";
+  version = "2.2.12";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = finalAttrs.version;
-    hash = "sha256-0dyDT+Y8FkBeBPYbY3buF9xhE59GmXZ6C49tuXNf8Tw=";
+    hash = "sha256-jcfTgXYt/Sok7NUVbxNiXjetoSTN3bFKgOLRBv3vU6Y=";
   };
 
   nativeBuildInputs = [
