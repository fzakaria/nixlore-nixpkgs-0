From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flycast: add tallesCoelho as maintainer
Date: Wed, 19 Aug 2026 23:00:59 +0000
Message-ID: <554509.patch.6b3d798b891c@nixpkgs.nixlore.dev>
In-Reply-To: <554509@nixpkgs.nixlore.dev>
References: <554509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554509/commits/6b3d798b891c8325b0d8434c2f4f3294b9d36c47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80b2aa4165584463e0a8ed2e56f809103fa5040d)
---
 pkgs/by-name/fl/flycast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index c9ab0cfedf83..8c4770cc5725 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -62,6 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flycast";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tallesCoelho ];
   };
 })
