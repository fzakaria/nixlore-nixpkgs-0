From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livi: 0.6.0 -> 0.6.1
Date: Fri, 06 Nov 2026 05:11:09 +0000
Message-ID: <583869.patch.d7fa7cb57b38@nixpkgs.nixlore.dev>
In-Reply-To: <583869@nixpkgs.nixlore.dev>
References: <583869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583869/commits/d7fa7cb57b3813d598c80f87d5f7184ed5c3c02f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
index 3cafe4808d03..58ec1c803f81 100644
--- a/pkgs/by-name/li/livi/package.nix
+++ b/pkgs/by-name/li/livi/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "livi";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitLab {
     owner = "guidog";
     repo = "livi";
     domain = "gitlab.gnome.org";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pocx1ebA0b5nWOI5oRXQ16dIElxGlJI+5bwt+Qq5jDA=";
+    hash = "sha256-dEOQr/kZinaY6BiaWjo8wNeTuT30ZqPC6wTd+bVPMAU=";
   };
   nativeBuildInputs = [
     meson
