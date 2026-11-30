From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knxd: 0.14.75 -> 0.14.78
Date: Mon, 30 Nov 2026 12:53:27 +0000
Message-ID: <595549.patch.beb413369886@nixpkgs.nixlore.dev>
In-Reply-To: <595549@nixpkgs.nixlore.dev>
References: <595549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595549/commits/beb41336988608d4c5e4585d2fee49fb3c61e741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knxd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
index 0cf316ab686d..d8c8df984522 100644
--- a/pkgs/by-name/kn/knxd/package.nix
+++ b/pkgs/by-name/kn/knxd/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "knxd";
-  version = "0.14.75";
+  version = "0.14.78";
 
   src = fetchFromGitHub {
     owner = "knxd";
     repo = "knxd";
     tag = finalAttrs.version;
-    hash = "sha256-3C88YfUfqTbxL2/SflJ1sIv/R9lLLMyfFZkRRvV59qg=";
+    hash = "sha256-VA7310cQE+8QEFbt+ydOBA44vbTw28TmjWBu06zgxfE=";
   };
 
   postPatch = ''
