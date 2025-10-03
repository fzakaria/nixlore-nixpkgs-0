From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libressl: 4.0.0 -> 4.1.0
Date: Fri, 03 Oct 2025 08:54:20 +0000
Message-ID: <448178.patch.689f3c2c4d7c@nixpkgs.nixlore.dev>
In-Reply-To: <448178@nixpkgs.nixlore.dev>
References: <448178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448178/commits/689f3c2c4d7c592cb535e40c126363e30fb05712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 928af85c843949d065fe7ef242471af5cd0b1948)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb0e4cc44a9d..911cc91bbb80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9333,7 +9333,7 @@ with pkgs;
     libressl_4_1
     ;
 
-  libressl = libressl_4_0;
+  libressl = libressl_4_1;
 
   openssl = openssl_3_4;
 
