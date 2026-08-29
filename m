From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openssl_4_0: 4.0.1 -> 4.0.2
Date: Sat, 29 Aug 2026 06:03:51 +0000
Message-ID: <557614.patch.16b80ffbc1d7@nixpkgs.nixlore.dev>
In-Reply-To: <557614@nixpkgs.nixlore.dev>
References: <557614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557614/commits/16b80ffbc1d7eb2bdc64cfe338fccbc409bed9a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openssl/openssl/releases/tag/openssl-4.0.2
(cherry picked from commit be467b2cf5dbb53946e437593a4f99d68c2401fa)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index eb3c40406b84..e2d56c362b49 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -535,8 +535,8 @@ in
   };
 
   openssl_4_0 = common {
-    version = "4.0.1";
-    hash = "sha256-LbPzoNbqS1nh8JSs4sjNU23/uHzcOQhMWvoeb3833Qk=";
+    version = "4.0.2";
+    hash = "sha256-c2tGdTD5FnN7cDExDMsh2CGMYinmHo4WDNHTRYzVQ6g=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
