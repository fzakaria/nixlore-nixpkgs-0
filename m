From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopodder: 1.3.0 -> 1.4.0
Date: Wed, 07 Oct 2026 15:37:15 +0000
Message-ID: <571370.patch.b3af0066415a@nixpkgs.nixlore.dev>
In-Reply-To: <571370@nixpkgs.nixlore.dev>
References: <571370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571370/commits/b3af0066415a69f2081c9712edb1d3950674b243
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index 37c27e6ac222..baab28cc273e 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 # Temporary until buildGoModule updates to 1.27
 buildGo127Module (finalAttrs: {
   pname = "gopodder";
-  version = "1.3.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v9ST59H2g3pYT9xA+q8Z+2p5ROX+T1BArihfaRxMLL0=";
+    hash = "sha256-t7L67C5U5B0GkTPDUKO5O6xkaupoKTST6exNGpnohyc=";
   };
 
-  vendorHash = "sha256-I/T/+UJpDiPqH8yd1J61NYcrybRQC4E2M6yLio0ficU=";
+  vendorHash = "sha256-41cuCmsmo8gI/sCCbtrLmIGRGeTe/N6/IVdDIkxer8E=";
 
   dontPatchELF = true;
 
