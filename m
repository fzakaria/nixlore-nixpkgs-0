From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/git: add mushrowan to maintainers
Date: Sat, 03 Jan 2026 20:44:29 +0000
Message-ID: <476697.patch.0d0cae402f25@nixpkgs.nixlore.dev>
In-Reply-To: <476697@nixpkgs.nixlore.dev>
References: <476697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476697/commits/0d0cae402f25f5eaa460e905f7d6473b7f72a44c
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
