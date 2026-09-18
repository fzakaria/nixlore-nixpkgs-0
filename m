From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfix: add novalkun to maintainers
Date: Fri, 18 Sep 2026 09:16:47 +0000
Message-ID: <564498.patch.aa9d305967bd@nixpkgs.nixlore.dev>
In-Reply-To: <564498@nixpkgs.nixlore.dev>
References: <564498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564498/commits/aa9d305967bd6322e2eebdf7da13fa7c3499c105
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41ef9b936b84ccc599314dde5f3a2a38977483f6)
---
 pkgs/by-name/ne/nerdfix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nerdfix/package.nix b/pkgs/by-name/ne/nerdfix/package.nix
index 917e42368617..9b063ed11c02 100644
--- a/pkgs/by-name/ne/nerdfix/package.nix
+++ b/pkgs/by-name/ne/nerdfix/package.nix
@@ -26,6 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
   };
 })
