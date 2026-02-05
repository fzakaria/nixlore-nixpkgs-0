From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] bomly: 0.30.1 -> 0.30.2
Date: Thu, 05 Feb 2026 16:52:14 +0000
Message-ID: <487343.patch.99267f3fd019@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/99267f3fd0192e62db043ac235d1ce24a0679ed7
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index f4f4befd4bf5..0e68cf9c7cb7 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.30.1";
+  version = "0.30.2";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iXL6LXUj9RGkmaPj9hzJjfqPF1ED6j84mTeuYY6uXuY=";
+    hash = "sha256-Kr/YkBh4jNvgGckuqpGMLSBmqRFH/nfmv+Yl+aW0aqU=";
   };
 
-  vendorHash = "sha256-qhpTpuBRuxU+U+ZfBNnGPPazdDF6O9NcV2QoB2Atl+4=";
+  vendorHash = "sha256-kihiOYHLzuEQ8zvokfec0byphislP2XtWo6nH4y55j0=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
