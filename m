From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu_1: 1.22 -> 1.23.0
Date: Wed, 05 Aug 2026 02:07:25 +0000
Message-ID: <549369.patch.1a1e114ca592@nixpkgs.nixlore.dev>
In-Reply-To: <549369@nixpkgs.nixlore.dev>
References: <549369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549369/commits/1a1e114ca59287afba815de5ee9554a41cedca43
X-GitHub-Login: r-ryantm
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
