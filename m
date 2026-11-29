From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-c8y-cli: 2.56.1 -> 2.59.0
Date: Sun, 29 Nov 2026 03:27:17 +0000
Message-ID: <594864.patch.45dce6aaf1ad@nixpkgs.nixlore.dev>
In-Reply-To: <594864@nixpkgs.nixlore.dev>
References: <594864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594864/commits/45dce6aaf1ad53868ba7c4c40be11bb1657261e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-c8y-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
index 74eb93d372ef..ef0d1384a20d 100644
--- a/pkgs/by-name/go/go-c8y-cli/package.nix
+++ b/pkgs/by-name/go/go-c8y-cli/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-c8y-cli";
-  version = "2.56.1";
+  version = "2.59.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "reubenmiller";
     repo = "go-c8y-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dmR+1wTRTzrgrl1vAwDIQvcbTbKuYqL9klnjhSMES+w=";
+    hash = "sha256-67e6mieFnHqvtAlFSk1eKzJ9AT97z/ng/piDcZ6i+zU=";
   };
 
-  vendorHash = "sha256-k9TWPmrt7dFLjuOtUMXXzEMztQo5kLjgd2RdjPPlmKM=";
+  vendorHash = "sha256-ZmVrEaCj0AphqThXSoTrPYoOPGJZ4EhXe6HLu3fOR7Y=";
 
   # subPackage cmd/gen-docs is only built here to generate man pages in
   # postInstall and is removed again in postInstall.
