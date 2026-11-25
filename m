From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldx: 1.6.0 -> 1.6.1
Date: Wed, 25 Nov 2026 13:55:20 +0000
Message-ID: <593077.patch.6648c9ce340a@nixpkgs.nixlore.dev>
In-Reply-To: <593077@nixpkgs.nixlore.dev>
References: <593077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593077/commits/6648c9ce340ab44ea398055b6fd2a4473d298d78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
index 0ce040ff215f..fcbbd109ec1d 100644
--- a/pkgs/by-name/tl/tldx/package.nix
+++ b/pkgs/by-name/tl/tldx/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tldx";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "brandonyoungdev";
     repo = "tldx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vQgEfbUsWM+UN7jEMfAy/ufjq9lA9xRiLdeZSWGmF6c=";
+    hash = "sha256-KLVxt7/bX8EEfKAnSyoCghNJX9uj16SRVl3urUzxGKg=";
   };
 
-  vendorHash = "sha256-HLajM4Ary2GT+R9Pv7LVGwXKl4mxWvyPdCE4exzg+a4=";
+  vendorHash = "sha256-uikVWlPKslfpjJ2w6mDI6rc8/Md1jrcABcj9yjkilYw=";
 
   ldflags = [
     "-s"
