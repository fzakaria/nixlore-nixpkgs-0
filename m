From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl_4_1: init at 4.1.0
Date: Fri, 03 Oct 2025 08:54:19 +0000
Message-ID: <448178.patch.9f4af2bb46c7@nixpkgs.nixlore.dev>
In-Reply-To: <448178@nixpkgs.nixlore.dev>
References: <448178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448178/commits/9f4af2bb46c7d95e7db6753ea083f3fe0c79fe95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a087a5760b89244c19505541f5ca060e712634b8)
---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 9e2503c1da79..fd4cfe7ac0c0 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -191,4 +191,9 @@ in
       })
     ];
   };
+
+  libressl_4_1 = generic {
+    version = "4.1.0";
+    hash = "sha256-D3HBa9NL2qzNy5al2UpJIb+2EuxuDrp6gNiFTu/Yu2E=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 738742dd758d..fb0e4cc44a9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9330,6 +9330,7 @@ with pkgs;
     libressl_3_8
     libressl_3_9
     libressl_4_0
+    libressl_4_1
     ;
 
   libressl = libressl_4_0;
