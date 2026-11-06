From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spire: 1.15.5 -> 1.16.0
Date: Fri, 06 Nov 2026 00:48:52 +0000
Message-ID: <583833.patch.7f5932112fe3@nixpkgs.nixlore.dev>
In-Reply-To: <583833@nixpkgs.nixlore.dev>
References: <583833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583833/commits/7f5932112fe3f349db8ffe98574b1627fef02cdf
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spiffe/spire/compare/v1.15.5...v1.16.0

Changelog: https://github.com/spiffe/spire/releases/tag/v1.16.0
---
 pkgs/by-name/sp/spire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
index dae83a966473..551c4c1bedaa 100644
--- a/pkgs/by-name/sp/spire/package.nix
+++ b/pkgs/by-name/sp/spire/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "spire";
-  version = "1.15.5";
+  version = "1.16.0";
 
   outputs = [
     "out"
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "spiffe";
     repo = "spire";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-PB9YWdJR7Iy5CXh4fPyp6buUQkijT9SW0Dx5dVGD5z0=";
+    sha256 = "sha256-tZZNekIoik4BXi+xAcsg+Sxuw0QSI1RpmdYWTmUvOlk=";
   };
 
   # Needed for github.co/google/go-tpm-tools/simulator  which contains non-go files that `go mod vendor` strips
   proxyVendor = true;
-  vendorHash = "sha256-4DLJ66GyhneMNSLMBb6lUUoYo63zoCDeXWxMv22NRfU=";
+  vendorHash = "sha256-h4NVzDZFypZbBM4WIh6bRTRe0gs0H6FDsGCdgDBlii8=";
 
   buildInputs = [ openssl ];
 
