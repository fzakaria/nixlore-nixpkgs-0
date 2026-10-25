From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: 3.4.0 -> 3.4.1
Date: Sun, 25 Oct 2026 05:43:33 +0000
Message-ID: <578634.patch.879e7ba8b436@nixpkgs.nixlore.dev>
In-Reply-To: <578634@nixpkgs.nixlore.dev>
References: <578634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578634/commits/879e7ba8b436f9a9e9d38de9ecc265bf2bc88530
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 70bc6c335f93..151c26771139 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -30,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gram";
-  version = "3.4.0";
+  version = "3.4.1";
 
   outputs = [
     "out"
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GramEditor";
     repo = "gram";
     tag = finalAttrs.version;
-    hash = "sha256-ri9dqB4FmLOcU2WLixb47HEqLhDQbIcDm5rkhfdHNYg=";
+    hash = "sha256-+arejkex6DnnIVivt4ACuGUUNfePIXC0Y5WRGIBB9Hw=";
   };
 
-  cargoHash = "sha256-0pfY7H1K6+7BnAi/ewWQz65QkiR4eRfLeCo5U4wJQok=";
+  cargoHash = "sha256-0sTtUSCtjvdJPkpzNgd4Rk0g7Fn3w8uttfuEtl53kbQ=";
 
   __structuredAttrs = true;
 
