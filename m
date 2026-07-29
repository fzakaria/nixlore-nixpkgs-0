From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/paperless: remove snarky comment
Date: Wed, 29 Jul 2026 11:59:51 +0000
Message-ID: <547066.patch.0d77a9070069@nixpkgs.nixlore.dev>
In-Reply-To: <547066@nixpkgs.nixlore.dev>
References: <547066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547066/commits/0d77a9070069db62a24215e0cd220b7ab9920dec
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperless.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index fe260b7e5f80..d9691fd2cb43 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -36,7 +36,7 @@
               };
             };
 
-            # OOMs randomly otherwise. ✨️AI✨️ or something idk.
+            # OOMs randomly otherwise
             virtualisation.memorySize = 2048;
           };
         postgres = {
