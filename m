From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tideways-daemon: 1.18.16 -> 1.19.2
Date: Mon, 16 Nov 2026 11:33:50 +0000
Message-ID: <588974.patch.4ad9f98a19bf@nixpkgs.nixlore.dev>
In-Reply-To: <588974@nixpkgs.nixlore.dev>
References: <588974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588974/commits/4ad9f98a19bfa6679b48ff20e386533b78780b6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tideways-daemon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tideways-daemon/package.nix b/pkgs/by-name/ti/tideways-daemon/package.nix
index d60c1651368c..361b0026317a 100644
--- a/pkgs/by-name/ti/tideways-daemon/package.nix
+++ b/pkgs/by-name/ti/tideways-daemon/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tideways-daemon";
-  version = "1.18.16";
+  version = "1.19.2";
 
   src =
     finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
@@ -28,15 +28,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://tideways.s3.amazonaws.com/daemon/${finalAttrs.version}/tideways-daemon_linux_amd64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-9K1DZg45QYcAB6ChuENZe8SsXyFp/1/uFnX857FbhYc=";
+        hash = "sha256-R2CHEwvyll5L84epInX7w3RZ3xNv38uViEZjdr9eiP0=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://tideways.s3.amazonaws.com/daemon/${finalAttrs.version}/tideways-daemon_linux_aarch64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-NnquXXG7XWEV0uCQM6397Ic+FzrZNEAGqiBAifoe950=";
+        hash = "sha256-omvJWJaKbcqgO+qT8pqDelWBFX8+LiwONTE7JYRjz7A=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://tideways.s3.amazonaws.com/daemon/${finalAttrs.version}/tideways-daemon_macos_arm64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-xBfrTi1thIzq8KvHdscJTcUSYxOeIEmAGoSVNrXXbTk=";
+        hash = "sha256-Jh/gh1L1jIgND2iflFMwRzhB1CPXCp6XT0X8tNJoGcg=";
       };
     };
     updateScript = "${
