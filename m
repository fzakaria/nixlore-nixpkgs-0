From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monocraft: add coca to maintainers
Date: Wed, 17 Dec 2025 21:01:14 +0000
Message-ID: <471809.patch.259c67bc323e@nixpkgs.nixlore.dev>
In-Reply-To: <471809@nixpkgs.nixlore.dev>
References: <471809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471809/commits/259c67bc323ea3b43fdc98e177744bf0bcf5a105
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monocraft/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monocraft/package.nix b/pkgs/by-name/mo/monocraft/package.nix
index d967852c8c3b..671d7c82c069 100644
--- a/pkgs/by-name/mo/monocraft/package.nix
+++ b/pkgs/by-name/mo/monocraft/package.nix
@@ -41,6 +41,9 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/IdreesInc/Monocraft";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ zhaofengli ];
+    maintainers = with lib.maintainers; [
+      zhaofengli
+      coca
+    ];
   };
 }
