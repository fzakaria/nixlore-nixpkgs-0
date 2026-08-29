From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssl_3_5: 3.5.7 -> 3.5.8
Date: Sat, 29 Aug 2026 06:03:50 +0000
Message-ID: <557614.patch.3c56224ac75d@nixpkgs.nixlore.dev>
In-Reply-To: <557614@nixpkgs.nixlore.dev>
References: <557614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557614/commits/3c56224ac75d3436ed5350f5ae411277fddfeabd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openssl/openssl/releases/tag/openssl-3.5.8
(cherry picked from commit 2a33cb7d903cd94a41a43eac84cebb7661404f51)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 63e9ecd6e87a..eb3c40406b84 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -474,8 +474,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.7";
-    hash = "sha256-qMDSilKcpID582z1eS4s0hmEVSo8jkqhGiSqMa6smOg=";
+    version = "3.5.8";
+    hash = "sha256-qPhKOZGOxkFc52XZtCnTE7qXuBQxacFy5zS5UURk9bI=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
