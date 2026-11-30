From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu_1: 1.23.0 -> 1.24.1
Date: Mon, 30 Nov 2026 11:04:50 +0000
Message-ID: <595514.patch.9ade6068114d@nixpkgs.nixlore.dev>
In-Reply-To: <595514@nixpkgs.nixlore.dev>
References: <595514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595514/commits/9ade6068114d918a62ab6b9ef3b049a0f483410e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdu_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu_1/package.nix b/pkgs/by-name/nc/ncdu_1/package.nix
index 1f4c94bd8349..937c54f035ed 100644
--- a/pkgs/by-name/nc/ncdu_1/package.nix
+++ b/pkgs/by-name/nc/ncdu_1/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "1.23.0";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "BratishkaErik";
     repo = "ncdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XhBZlcQ7QmzdmNjHa0saWZUkqbGPD041Y2IW13Y3R40=";
+    hash = "sha256-gPqyO0C6HdPyRbyaFzdc8C1FKMi29T9YuLlOwZ7jyCw=";
   };
 
   __structuredAttrs = true;
