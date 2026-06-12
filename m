From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssl_3_5: 3.5.6 -> 3.5.7
Date: Fri, 12 Jun 2026 07:18:40 +0000
Message-ID: <530955.patch.cd221fe379a3@nixpkgs.nixlore.dev>
In-Reply-To: <530955@nixpkgs.nixlore.dev>
References: <530955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530955/commits/cd221fe379a37ab65f06e3cc63c672b3f3762d5c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix multiple CVEs.

See: https://github.com/openssl/openssl/releases/tag/openssl-3.5.7

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index d09275e06112..f360c198baad 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -475,8 +475,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.6";
-    hash = "sha256-3q58gMupnEtPlA7K2zwzOLE8t3QYQJI45X1/MfKjtzY=";
+    version = "3.5.7";
+    hash = "sha256-qMDSilKcpID582z1eS4s0hmEVSo8jkqhGiSqMa6smOg=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
