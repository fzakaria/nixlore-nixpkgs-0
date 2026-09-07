From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-c8y-cli: 2.55.0 -> 2.56.0
Date: Mon, 07 Sep 2026 13:04:17 +0000
Message-ID: <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
In-Reply-To: <560884@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884/commits/8a8caca6b6174925d4a1583e1b64b9fcc35dbd66
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-c8y-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
index 69987ba63289..65fd197e7211 100644
--- a/pkgs/by-name/go/go-c8y-cli/package.nix
+++ b/pkgs/by-name/go/go-c8y-cli/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-c8y-cli";
-  version = "2.55.0";
+  version = "2.56.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "reubenmiller";
     repo = "go-c8y-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-swD2mFVn/N38HhdU8SCbmqcefyzWl4k/ARHkktYo2mQ=";
+    hash = "sha256-IQjPN5vkl+JK0XMpX9ILjHg8Crf5vq+caJHXMJP8UKA=";
   };
 
-  vendorHash = "sha256-1h4kdtdYUPqyCIhEDFRP2guduc2aXvvbolDIIFqrES0=";
+  vendorHash = "sha256-k9TWPmrt7dFLjuOtUMXXzEMztQo5kLjgd2RdjPPlmKM=";
 
   # subPackage cmd/gen-docs is only built here to generate man pages in
   # postInstall and is removed again in postInstall.
