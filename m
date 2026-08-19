From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] ncdu_1: 1.22 -> 1.23.0
Date: Wed, 19 Aug 2026 10:14:07 +0000
Message-ID: <554240.patch.e9d524892faf@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/e9d524892faf1157bf96d462678760195b070b30
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdu/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/1.nix b/pkgs/by-name/nc/ncdu/1.nix
index d73ddd58536a..1f4c94bd8349 100644
--- a/pkgs/by-name/nc/ncdu/1.nix
+++ b/pkgs/by-name/nc/ncdu/1.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "1.22";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "BratishkaErik";
     repo = "ncdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KcI3sXyD/gt+n8JbSdzdoQYNmjKMPLlIPpZSPAHGb40=";
+    hash = "sha256-XhBZlcQ7QmzdmNjHa0saWZUkqbGPD041Y2IW13Y3R40=";
   };
 
   __structuredAttrs = true;
