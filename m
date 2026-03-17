From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-vec: add sarahec as maintainer
Date: Tue, 17 Mar 2026 22:01:59 +0000
Message-ID: <500848.patch.2d62c68a0df6@nixpkgs.nixlore.dev>
In-Reply-To: <500848@nixpkgs.nixlore.dev>
References: <500848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500848/commits/2d62c68a0df623ac82cfe14db2d280b6d71961e8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-vec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlite-vec/package.nix b/pkgs/by-name/sq/sqlite-vec/package.nix
index 97817b03cc21..3045275d6d1a 100644
--- a/pkgs/by-name/sq/sqlite-vec/package.nix
+++ b/pkgs/by-name/sq/sqlite-vec/package.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/asg017/sqlite-vec";
     changelog = "https://github.com/asg017/sqlite-vec/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.anmonteiro ];
+    maintainers = with lib.maintainers; [
+      anmonteiro
+      sarahec
+    ];
     platforms = lib.platforms.unix;
   };
 })
