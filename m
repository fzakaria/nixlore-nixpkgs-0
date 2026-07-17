From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbedtls_4: 4.1.0 -> 4.2.0
Date: Fri, 17 Jul 2026 12:20:10 +0000
Message-ID: <542929.patch.67204887a806@nixpkgs.nixlore.dev>
In-Reply-To: <542929@nixpkgs.nixlore.dev>
References: <542929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542929/commits/67204887a8063f488e9077aa4c9da7946d9de780
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbedtls/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbedtls/4.nix b/pkgs/by-name/mb/mbedtls/4.nix
index bc20e80be986..82e5db2fd732 100644
--- a/pkgs/by-name/mb/mbedtls/4.nix
+++ b/pkgs/by-name/mb/mbedtls/4.nix
@@ -5,8 +5,8 @@
 }:
 
 callPackage ./generic.nix {
-  version = "4.1.0";
-  hash = "sha256-TA1uka13So8URttw+JJVdKIL+IonkhIQSc0IfraXpIM=";
+  version = "4.2.0";
+  hash = "sha256-Xz5W5zYPNlASPyc1/Sz2O1LONdxpUkg1hgzKdax/3ag=";
 
   patches = [
     # Fixes the build with GCC 14 on aarch64.
