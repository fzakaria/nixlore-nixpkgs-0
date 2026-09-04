From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gow: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:49 +0000
Message-ID: <559749.patch.f6cf5d902e49@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/f6cf5d902e49797eb5d51d8b15b57d975c74b46c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
index 0d6ffc81d47b..5a209c44ffb7 100644
--- a/pkgs/by-name/go/gow/package.nix
+++ b/pkgs/by-name/go/gow/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/mitranim/gow";
     description = "Missing watch mode for Go commands";
-    mainProgram = "gox";
+    mainProgram = "gow";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ baloo ];
   };
