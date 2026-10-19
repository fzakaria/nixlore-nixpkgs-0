From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopodder: 1.4.0 -> 1.4.1
Date: Mon, 19 Oct 2026 02:00:49 +0000
Message-ID: <575820.patch.5e8d04d6db84@nixpkgs.nixlore.dev>
In-Reply-To: <575820@nixpkgs.nixlore.dev>
References: <575820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575820/commits/5e8d04d6db84aa8afdd246355a7c7910ed4e4b78
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index baab28cc273e..fdaeb93932bd 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 # Temporary until buildGoModule updates to 1.27
 buildGo127Module (finalAttrs: {
   pname = "gopodder";
-  version = "1.4.0";
+  version = "1.4.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t7L67C5U5B0GkTPDUKO5O6xkaupoKTST6exNGpnohyc=";
+    hash = "sha256-K/+EIBrsree4gbnuenNozqgLm8jG1dhUh0ZLyIj6TIo=";
   };
 
-  vendorHash = "sha256-41cuCmsmo8gI/sCCbtrLmIGRGeTe/N6/IVdDIkxer8E=";
+  vendorHash = "sha256-UsTxJhQwDFqQgrLOn5JGyd/UoQAXjAkxf1Q5f0XNEkY=";
 
   dontPatchELF = true;
 
