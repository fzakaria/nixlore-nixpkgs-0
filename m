From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] dosfstools: add `meta.changelog`
Date: Tue, 17 Nov 2026 10:50:27 +0000
Message-ID: <589460.patch.e45c2b3b66ad@nixpkgs.nixlore.dev>
In-Reply-To: <589460@nixpkgs.nixlore.dev>
References: <589460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589460/commits/e45c2b3b66ad45e4edd35ef391e79062fecd9bba
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index 42f1dcf4355c..f48858bd4dbc 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Utilities for creating and checking FAT and VFAT file systems";
     homepage = "https://github.com/dosfstools/dosfstools";
+    changelog = "https://github.com/dosfstools/dosfstools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
     maintainers = [
