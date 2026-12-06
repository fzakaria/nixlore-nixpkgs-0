From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-dynamic-dns: 4.5.16 -> 4.5.18
Date: Sun, 06 Dec 2026 02:10:09 +0000
Message-ID: <598172.patch.bf576cd5578b@nixpkgs.nixlore.dev>
In-Reply-To: <598172@nixpkgs.nixlore.dev>
References: <598172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598172/commits/bf576cd5578b42b3e86e9acf0d8fc31ecd001b97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
index c134dc883785..d4fb69c3c5b5 100644
--- a/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
+++ b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cloudflare-dynamic-dns";
-  version = "4.5.16";
+  version = "4.5.18";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "zebradil";
     repo = "cloudflare-dynamic-dns";
     tag = finalAttrs.version;
-    hash = "sha256-nQChIAhCyQ4TuP5rUqmWfl3ODNizbBsRWssu3L5URLE=";
+    hash = "sha256-ajP3JcOe7N8QTnW3ADAbt8Bjb/KFe3QEe4Ia0gzJlF0=";
   };
 
-  vendorHash = "sha256-V0o6Zv8lKwDKzFvKdV37pxlHrZZcuzKRsv0kHtHpp2I=";
+  vendorHash = "sha256-HYDyuhbapOuo7Q8tZqdgqGYCqak2Ln0xVvn3RI4YhD4=";
 
   subPackages = ".";
 
