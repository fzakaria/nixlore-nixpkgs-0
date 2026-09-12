From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] microcad: add aarch64-linux to supported platforms
Date: Sat, 12 Sep 2026 07:06:10 +0000
Message-ID: <562497.patch.b834bb7fbc56@nixpkgs.nixlore.dev>
In-Reply-To: <562497@nixpkgs.nixlore.dev>
References: <562497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562497/commits/b834bb7fbc568245f2886955601f2bb515d8a8d0
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcad/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index b3e479536d7d..7b711b653b0e 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -38,7 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     mainProgram = "microcad";
     donationPage = "https://opencollective.com/microcad/donate";
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ]
+    ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ fred441a ];
   };
 })
