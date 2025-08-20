From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_15: 0.15.0 -> 0.15.1
Date: Wed, 20 Aug 2025 07:13:50 +0000
Message-ID: <435196.patch.b1f7d15e1c96@nixpkgs.nixlore.dev>
In-Reply-To: <435196@nixpkgs.nixlore.dev>
References: <435196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435196/commits/b1f7d15e1c96fb0c34f69db7651ad2fc3fa322e5
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index e1a322d7d583..5ebcde79031c 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -16,9 +16,9 @@ let
       llvmPackages = llvmPackages_19;
       hash = "sha256-DhVJIY/z12PJZdb5j4dnCRb7k1CmeQVOnayYRP8azDI=";
     };
-    "0.15.0" = {
+    "0.15.1" = {
       llvmPackages = llvmPackages_20;
-      hash = "sha256-gsWK7RUfkXTT/JHN1f5zk0NjBYErs4rhgzA5J5lKnPI=";
+      hash = "sha256-RFbJYeTHj/aNjWSsG+HHtmOL1VY4dpvJjbx04OhF4bI=";
     };
   }
   // zigVersions;
