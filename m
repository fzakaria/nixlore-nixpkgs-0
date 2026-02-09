From: "Nicholas Ciechanowski" <nicholas@ciech.anow.ski>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lux-cli: add `ALameLlama` to maintainers
Date: Mon, 09 Feb 2026 02:11:49 +0000
Message-ID: <488556.patch.8446edb83ade@nixpkgs.nixlore.dev>
In-Reply-To: <488556@nixpkgs.nixlore.dev>
References: <488556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488556/commits/8446edb83adee57f56f3c1bb8a6032faa8447f6b
X-GitHub-Login: ALameLlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 2 +-
 pkgs/by-name/lu/lux-cli/package.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c111812667dc..6b60ac00d277 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1044,7 +1044,7 @@
     keys = [ { fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72"; } ];
   };
   ALameLlama = {
-    email = "NicholasACiechanowski@gmail.com";
+    email = "nicholas@ciech.anow.ski";
     name = "Nicholas Ciechanowski";
     github = "ALameLlama";
     githubId = 55490546;
diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 8746347bafd0..bd7d48e56318 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -90,6 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       mrcjkb
+      ALameLlama
     ];
     platforms = lib.platforms.all;
     mainProgram = "lx";
