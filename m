From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgpkg: 0.49.0 -> 0.49.2
Date: Wed, 25 Nov 2026 01:43:25 +0000
Message-ID: <592779.patch.30f0246abfd6@nixpkgs.nixlore.dev>
In-Reply-To: <592779@nixpkgs.nixlore.dev>
References: <592779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592779/commits/30f0246abfd6c5af21eeaaef9d310ac56c295483
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
index edda791d1c1e..275527667132 100644
--- a/pkgs/by-name/im/imgpkg/package.nix
+++ b/pkgs/by-name/im/imgpkg/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "imgpkg";
-  version = "0.49.0";
+  version = "0.49.2";
 
   src = fetchFromGitHub {
     owner = "carvel-dev";
     repo = "imgpkg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DISjXrECT9L7wJ9blLSxOTd6azNWGySk9qL1++pCqZw=";
+    hash = "sha256-v68lxuxYxhzBmoqpfMeZ/xeF61me1jyrZnMd/vmfvQI=";
   };
 
   vendorHash = null;
