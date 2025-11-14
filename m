From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libeduvpn-common: 3.0.0 -> 4.0.0
Date: Fri, 14 Nov 2025 09:15:14 +0000
Message-ID: <461516.patch.3ce7861435a3@nixpkgs.nixlore.dev>
In-Reply-To: <461516@nixpkgs.nixlore.dev>
References: <461516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461516/commits/3ce7861435a3b602fdeddffe36cd363b30aaa6f2
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/eduVPN/eduvpn-common/releases/tag/4.0.0
---
 pkgs/by-name/li/libeduvpn-common/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index e38f20f5f825..41c3da6f1c63 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -6,11 +6,11 @@
 
 buildGoModule rec {
   pname = "libeduvpn-common";
-  version = "3.0.0";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "https://codeberg.org/eduVPN/eduvpn-common/releases/download/${version}/eduvpn-common-${version}.tar.xz";
-    hash = "sha256-aQpOoY3rDF9DeQ/8tRYdBs4s2IdwAe62y9KfXPMsb4k=";
+    hash = "sha256-pMxcHiX6Ct6QpU13JnoEyqt7bd58dmOxoncIp6PDvgo=";
   };
 
   vendorHash = null;
@@ -28,9 +28,9 @@ buildGoModule rec {
   '';
 
   meta = {
-    changelog = "https://raw.githubusercontent.com/eduvpn/eduvpn-common/${version}/CHANGES.md";
+    changelog = "https://codeberg.org/eduVPN/eduvpn-common/raw/tag/${version}/CHANGES.md";
     description = "Code to be shared between eduVPN clients";
-    homepage = "https://github.com/eduvpn/eduvpn-common";
+    homepage = "https://codeberg.org/eduVPN/eduvpn-common";
     maintainers = with lib.maintainers; [
       benneti
       jwijenbergh
