From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/git: add mushrowan to maintainers
Date: Sat, 03 Jan 2026 21:35:10 +0000
Message-ID: <476715.patch.48b052fbf854@nixpkgs.nixlore.dev>
In-Reply-To: <476715@nixpkgs.nixlore.dev>
References: <476715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476715/commits/48b052fbf8548cd1a2ab54f38affc6b4dee8d568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d0cae402f25f5eaa460e905f7d6473b7f72a44c)
---
 nixos/modules/programs/git.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index e247ff1a7a33..90857863f69e 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -115,5 +115,5 @@ in
     })
   ];
 
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.mushrowan ];
 }
