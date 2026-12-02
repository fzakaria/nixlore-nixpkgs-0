From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages: 9.1 -> 9.3
Date: Wed, 02 Dec 2026 09:05:13 +0000
Message-ID: <596510.patch.cee366c46d80@nixpkgs.nixlore.dev>
In-Reply-To: <596510@nixpkgs.nixlore.dev>
References: <596510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596510/commits/cee366c46d8026a855a2d706c2897dc2f13165fe
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rocq-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 58960b0bd4cc..83ebd9232b33 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -342,6 +342,6 @@ rec {
   rocqPackages_9_2 = mkRocqPackages rocq-core_9_2;
   rocqPackages_9_3 = mkRocqPackages rocq-core_9_3;
 
-  rocqPackages = lib.recurseIntoAttrs rocqPackages_9_1;
+  rocqPackages = lib.recurseIntoAttrs rocqPackages_9_3;
   rocq-core = rocqPackages.rocq-core;
 }
