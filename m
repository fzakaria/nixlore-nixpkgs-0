From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopodder: 1.2.5 -> 1.3.0
Date: Thu, 01 Oct 2026 13:59:26 +0000
Message-ID: <569036.patch.f45fd690e360@nixpkgs.nixlore.dev>
In-Reply-To: <569036@nixpkgs.nixlore.dev>
References: <569036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569036/commits/f45fd690e360b91f7950fe72780c24d041260f08
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index 1e3f19604b33..37c27e6ac222 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 # Temporary until buildGoModule updates to 1.27
 buildGo127Module (finalAttrs: {
   pname = "gopodder";
-  version = "1.2.5";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oKaAiVFQqVB7ArqrUqWg8nWkygtqDjRotfyBDe0q4pY=";
+    hash = "sha256-v9ST59H2g3pYT9xA+q8Z+2p5ROX+T1BArihfaRxMLL0=";
   };
 
-  vendorHash = "sha256-MHgh84kzztPLETf3O24lNcfVuOKntKYidczqG8qEyzE=";
+  vendorHash = "sha256-I/T/+UJpDiPqH8yd1J61NYcrybRQC4E2M6yLio0ficU=";
 
   dontPatchELF = true;
 
