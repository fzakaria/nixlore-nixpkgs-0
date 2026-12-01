From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_4_0: 4.0.3 -> 4.0.4
Date: Tue, 01 Dec 2026 16:59:09 +0000
Message-ID: <596179.patch.0b890373b524@nixpkgs.nixlore.dev>
In-Reply-To: <596179@nixpkgs.nixlore.dev>
References: <596179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596179/commits/0b890373b524a04cb8867a0465670f9ae322feb7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/openssl/openssl/releases/tag/openssl-4.0.4
diff: openssl/openssl@openssl-4.0.3...openssl-4.0.4
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b09701b7aaae..b067e9e99294 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -538,8 +538,8 @@ in
   };
 
   openssl_4_0 = common {
-    version = "4.0.3";
-    hash = "sha256-MltcgGFnwTtAsf/q3+AkgZfADszEzxI+weKNLS/SFtk=";
+    version = "4.0.4";
+    hash = "sha256-iCJOqK2x4YAkZeLJCV3sx6uLRLVbm89zR0W/wqz6TNI=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
