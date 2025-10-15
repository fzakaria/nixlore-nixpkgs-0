From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libressl: 4.1.0 -> 4.2.0
Date: Wed, 15 Oct 2025 10:31:41 +0000
Message-ID: <452212.patch.7d0242f2dba3@nixpkgs.nixlore.dev>
In-Reply-To: <452212@nixpkgs.nixlore.dev>
References: <452212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452212/commits/7d0242f2dba3062e11c2d0c5513c50c003a406f7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 29be2facc0e8..7528e89a33d6 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -167,4 +167,9 @@ in
       } include/arch/loongarch64/opensslconf.h
     '';
   };
+
+  libressl_4_2 = generic {
+    version = "4.2.0";
+    hash = "sha256-D326RNfLjfjVPyz78ZVSVLwSjgCJWV8aui+s+u6ECLI=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c59749b7bc..15788f08675b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8324,9 +8324,10 @@ with pkgs;
     libressl_3_9
     libressl_4_0
     libressl_4_1
+    libressl_4_2
     ;
 
-  libressl = libressl_4_1;
+  libressl = libressl_4_2;
 
   openssl = openssl_3_5;
 
