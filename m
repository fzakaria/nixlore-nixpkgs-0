From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] librepo: fix changelog
Date: Sun, 03 May 2026 09:50:58 +0000
Message-ID: <516067.patch.74d6314ac7e8@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/74d6314ac7e86e87f7c0d16995b4572d425bfc14
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrong repo name
---
 pkgs/by-name/li/librepo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librepo/package.nix b/pkgs/by-name/li/librepo/package.nix
index 399f8b31168c..b1f02992cfc2 100644
--- a/pkgs/by-name/li/librepo/package.nix
+++ b/pkgs/by-name/li/librepo/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library providing C and Python (libcURL like) API for downloading linux repository metadata and packages";
     homepage = "https://rpm-software-management.github.io/librepo/";
-    changelog = "https://github.com/rpm-software-management/dnf5/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/rpm-software-management/librepo/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
