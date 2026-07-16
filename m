From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mimir: remove adamcstephens as maintainer
Date: Thu, 16 Jul 2026 17:33:42 +0000
Message-ID: <542659.patch.8a9214a0c461@nixpkgs.nixlore.dev>
In-Reply-To: <542659@nixpkgs.nixlore.dev>
References: <542659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542659/commits/8a9214a0c4615f26d734f2d1d0a462b5a9725331
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a16da6f0b24abab9aeb977a48111a5f9402baba)
---
 pkgs/by-name/mi/mimir/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index edc658f536d0..95b85faa5aff 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -67,7 +67,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       happysalada
       bryanhonof
-      adamcstephens
     ];
   };
 })
