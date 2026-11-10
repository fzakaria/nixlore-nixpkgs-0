From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] url-parser: 2.1.22 -> 2.1.25
Date: Tue, 10 Nov 2026 02:45:18 +0000
Message-ID: <585878.patch.2ab7addf112e@nixpkgs.nixlore.dev>
In-Reply-To: <585878@nixpkgs.nixlore.dev>
References: <585878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585878/commits/2ab7addf112e5333b47e6b60158c4e95962d520c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/url-parser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/url-parser/package.nix b/pkgs/by-name/ur/url-parser/package.nix
index 4fb7bb357284..b21653f694bb 100644
--- a/pkgs/by-name/ur/url-parser/package.nix
+++ b/pkgs/by-name/ur/url-parser/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "url-parser";
-  version = "2.1.22";
+  version = "2.1.25";
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "url-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U095AxIo8bQccqAXrhqIMgEf7jjmSqMq7mb7vI1GGpM=";
+    hash = "sha256-TpesNTrHpSVZW141C4UbbeVib6wVP0ct+F6+Eil1Sk8=";
   };
 
-  vendorHash = "sha256-aal4P5ZUvU/mkDllxDiO6hHvozQCbCuEGvgOjy7euBo=";
+  vendorHash = "sha256-gD3TWp5XANdnBMQYnsdV/KlESa7OMihGLOrI/A9BQFs=";
 
   ldflags = [
     "-s"
