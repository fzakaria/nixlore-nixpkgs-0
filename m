From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-multiaddr: mark as broken
Date: Fri, 07 Nov 2025 02:38:35 +0000
Message-ID: <459341.patch.e2ece1663823@nixpkgs.nixlore.dev>
In-Reply-To: <459341@nixpkgs.nixlore.dev>
References: <459341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459341/commits/e2ece166382394b566ec0571fc275c076226ead6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-multiaddr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
index 92bc2ac0987d..2fce67ddd6c3 100644
--- a/pkgs/development/python-modules/py-multiaddr/default.nix
+++ b/pkgs/development/python-modules/py-multiaddr/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
       asl20
     ];
     maintainers = with maintainers; [ Luflosi ];
+    broken = true; # depends on py-cid, now broken
   };
 }
