From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.148.2 -> 0.149.0
Date: Tue, 02 Sep 2025 21:12:34 +0000
Message-ID: <439718.patch.998e0100ab65@nixpkgs.nixlore.dev>
In-Reply-To: <439718@nixpkgs.nixlore.dev>
References: <439718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439718/commits/998e0100ab6553c2b904a4db12775844d816581e
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index d36b2d63f092..3ea7cd311de2 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hugo";
-  version = "0.148.2";
+  version = "0.149.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ILQRihdVkDrL5sEITfGzzMzXFmvYpO39s/QeUAVW6o=";
+    hash = "sha256-3SkLbb2noGz35QXOj/Rg/QrE+UDsrca02Dvolrmui7U=";
   };
 
-  vendorHash = "sha256-vckvhw1kpcI2SXSNjUR6u5o21qz9ZcWw+namDglpwxc=";
+  vendorHash = "sha256-dnjKFQnzwZjbQG1zmCrYQEt4qLokBgJPGucqPLmQXlI=";
 
   checkFlags =
     let
