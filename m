From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-http: 0.26.0.0 -> 0.26.0.1
Date: Wed, 26 Aug 2026 00:35:24 +0000
Message-ID: <556580.patch.d3d418817e7b@nixpkgs.nixlore.dev>
In-Reply-To: <556580@nixpkgs.nixlore.dev>
References: <556580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556580/commits/d3d418817e7bc55241ffd9828ed9135a56441338
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-http/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-http/default.nix b/pkgs/development/hare-third-party/hare-http/default.nix
index 1c3d671836c3..3d15a3276cd0 100644
--- a/pkgs/development/hare-third-party/hare-http/default.nix
+++ b/pkgs/development/hare-third-party/hare-http/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-http";
-  version = "0.26.0.0";
+  version = "0.26.0.1";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-http";
     tag = finalAttrs.version;
-    hash = "sha256-0NPLYuoAVvIiDH7d0KtJnmKX/C1ShdBZIo9w3EPsmkA=";
+    hash = "sha256-REpU2vqec758lRAXslY36xBmNdrvlvXIRv/n44G7Pn4=";
   };
 
   nativeBuildInputs = [ hareHook ];
