From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssl_3_5: 3.5.7 -> 3.5.8
Date: Fri, 28 Aug 2026 14:00:24 +0000
Message-ID: <557394.patch.2a33cb7d903c@nixpkgs.nixlore.dev>
In-Reply-To: <557394@nixpkgs.nixlore.dev>
References: <557394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557394/commits/2a33cb7d903cd94a41a43eac84cebb7661404f51
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openssl/openssl/releases/tag/openssl-3.5.8
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index ca4a449c0afa..ad607de60187 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -450,8 +450,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.7";
-    hash = "sha256-qMDSilKcpID582z1eS4s0hmEVSo8jkqhGiSqMa6smOg=";
+    version = "3.5.8";
+    hash = "sha256-qPhKOZGOxkFc52XZtCnTE7qXuBQxacFy5zS5UURk9bI=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
