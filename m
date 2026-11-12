From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.15.0 -> 2.16.0
Date: Thu, 12 Nov 2026 13:12:35 +0000
Message-ID: <587193.patch.3b0c6ec58289@nixpkgs.nixlore.dev>
In-Reply-To: <587193@nixpkgs.nixlore.dev>
References: <587193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587193/commits/3b0c6ec582893cdb7d03fc3e67106b1bd52d6581
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgpt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index c314c1de8e75..30fc59503182 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tgpt";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i0zQEBXAMgF3AnahJhwVZHqTqHgTtuy4kxdYxBDcER0=";
+    hash = "sha256-pEJAdpRZIhxTMDIfEmh+el4Uq7Qm6MISqXfU3Daqx74=";
   };
 
-  vendorHash = "sha256-oh1qKEmWoWK9fXgSfbHFgM8TWD14xNNRFw+YgqnXt00=";
+  vendorHash = "sha256-kZkOTu8a5DxifutBJz8EO+5yK9vt0HYzYtmy5Z8hFIA=";
 
   buildInputs = [ libx11 ];
 
