From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jan: add dfjay as maintainer
Date: Fri, 05 Jun 2026 22:05:50 +0000
Message-ID: <528605.patch.037cb5b6fd9a@nixpkgs.nixlore.dev>
In-Reply-To: <528605@nixpkgs.nixlore.dev>
References: <528605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528605/commits/037cb5b6fd9ab6b69ee43cf30432cc96cbe923a7
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index e3870a6b4056..80c0c89f5688 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -35,7 +35,7 @@ let
     homepage = "https://github.com/janhq/jan";
     license = lib.licenses.asl20;
     mainProgram = "Jan";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ dfjay ];
     platforms =
       lib.platforms.darwin
       ++ (with lib.systems.inspect; patternLogicalAnd patterns.isLinux patterns.isx86_64);
