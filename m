From: "Keegan Teal" <keeganteal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: 2.49.0 -> 2.57.0
Date: Wed, 22 Jul 2026 07:54:58 +0000
Message-ID: <544468.patch.f5a9f72cd862@nixpkgs.nixlore.dev>
In-Reply-To: <544468@nixpkgs.nixlore.dev>
References: <544468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544468/commits/f5a9f72cd8628df24ac0115b593d6d9c2f3f926f
X-GitHub-Login: kteal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
index c01031681476..3d465a89cac5 100644
--- a/pkgs/by-name/fo/foxglove-studio/package.nix
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -20,11 +20,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "foxglove-studio";
-  version = "2.49.0";
+  version = "2.57.0";
 
   src = fetchurl {
     url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
-    hash = "sha256-y6EowFo1XjC8A+kj3xc1YtcNqE6UPpwb21q28Qe/AmM=";
+    hash = "sha256-TiShJSbUFhUkITqsKbMRCgK5nY3aoIq4ozTqJl+t9Js=";
   };
 
   nativeBuildInputs = [
