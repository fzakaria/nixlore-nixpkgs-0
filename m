From: "ismay" <263015513+ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chore(kara): drop superfluous release type
Date: Sat, 21 Feb 2026 15:23:13 +0000
Message-ID: <492805.patch.2b98e17b1282@nixpkgs.nixlore.dev>
In-Reply-To: <492805@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805/commits/2b98e17b12821ea567a71fe6d299de95bd9c614a
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index 94409edb3ca1..6f09fe6392bd 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DCMAKE_INSTALL_PREFIX=$out/share/plasma/plasmoids/org.dhruv8sh.kara"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=OFF"
   ];
 
