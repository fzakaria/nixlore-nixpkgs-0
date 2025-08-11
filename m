From: "Kartik Gokte" <ksgokte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: added tools `splitblocks` and `tenant-injector`
Date: Mon, 11 Aug 2025 13:17:23 +0000
Message-ID: <432798.patch.80b31857c50d@nixpkgs.nixlore.dev>
In-Reply-To: <432798@nixpkgs.nixlore.dev>
References: <432798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432798/commits/80b31857c50d1ebb12f6ecdbc827c980db6b2a67
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 166629bfcde7..144099112432 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -30,6 +30,8 @@ buildGoModule rec {
     "list-deduplicated-blocks"
     "listblocks"
     "mark-blocks"
+    "splitblocks"
+    "tenant-injector"
     "undelete-blocks"
   ]);
 
