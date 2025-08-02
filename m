From: "mivorasu" <221005165+mivorasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sydbox: conform descriptions to the standards
Date: Sat, 02 Aug 2025 15:28:39 +0000
Message-ID: <430404.patch.075e70ab32ea@nixpkgs.nixlore.dev>
In-Reply-To: <430404@nixpkgs.nixlore.dev>
References: <430404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430404/commits/075e70ab32ea1d2df023a274c72b4a2fd39d54d2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee0866bddda29235c7c412a1596cfbe791273a81)
---
 pkgs/by-name/sy/sydbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 906d7b4bd139..10fc1ff3cf01 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "seccomp-based application sandbox";
+    description = "Seccomp-based application sandbox";
     homepage = "https://gitlab.exherbo.org/sydbox/sydbox";
     changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/${finalAttrs.src.tag}/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
