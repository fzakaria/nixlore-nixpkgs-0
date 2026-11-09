From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-file-utils: 0.28 -> 0.29
Date: Mon, 09 Nov 2026 12:34:24 +0000
Message-ID: <585427.patch.2d3cb94d24d5@nixpkgs.nixlore.dev>
In-Reply-To: <585427@nixpkgs.nixlore.dev>
References: <585427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585427/commits/2d3cb94d24d5919e8999ee1edd7346db3e6d7f35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-file-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/desktop-file-utils/package.nix b/pkgs/by-name/de/desktop-file-utils/package.nix
index b1dc3f5bd6c0..1756b729f0ee 100644
--- a/pkgs/by-name/de/desktop-file-utils/package.nix
+++ b/pkgs/by-name/de/desktop-file-utils/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "desktop-file-utils";
-  version = "0.28";
+  version = "0.29";
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/desktop-file-utils/releases/desktop-file-utils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-RAHU4jHYQsLegkI5WnSjlcpGjNlvX2ENgi3zNZSJinA=";
+    hash = "sha256-Zh8iW+TGZ6vEli8HVxfbQlK2PIRID203smBQ0Cnaj6A=";
   };
 
   nativeBuildInputs = [
