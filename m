From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livi: 0.5.0 -> 0.6.0
Date: Sat, 03 Oct 2026 01:20:58 +0000
Message-ID: <569634.patch.2f43f1cc00e6@nixpkgs.nixlore.dev>
In-Reply-To: <569634@nixpkgs.nixlore.dev>
References: <569634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569634/commits/2f43f1cc00e69447ca8a692a45d505652f5b6c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
index 61eca54ae7e5..3cafe4808d03 100644
--- a/pkgs/by-name/li/livi/package.nix
+++ b/pkgs/by-name/li/livi/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "livi";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitLab {
     owner = "guidog";
     repo = "livi";
     domain = "gitlab.gnome.org";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2GeukYT4hF68bD6h03mDLK1pIXJ/EKyB+2w7pjKa/+M=";
+    hash = "sha256-pocx1ebA0b5nWOI5oRXQ16dIElxGlJI+5bwt+Qq5jDA=";
   };
   nativeBuildInputs = [
     meson
