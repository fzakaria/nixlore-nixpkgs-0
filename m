From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-mergetool: 1.1.0 -> 1.2.0
Date: Sat, 28 Feb 2026 00:44:24 +0000
Message-ID: <495045.patch.3a4959e145a9@nixpkgs.nixlore.dev>
In-Reply-To: <495045@nixpkgs.nixlore.dev>
References: <495045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495045/commits/3a4959e145a9e037ed1c3a60aeebdac5c44abfc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-mergetool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-mergetool/package.nix b/pkgs/by-name/cl/claude-mergetool/package.nix
index 95962e9feead..f323cdc2ed54 100644
--- a/pkgs/by-name/cl/claude-mergetool/package.nix
+++ b/pkgs/by-name/cl/claude-mergetool/package.nix
@@ -6,7 +6,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.1.0";
+  version = "1.2.0";
 in
 rustPlatform.buildRustPackage {
   pname = "claude-mergetool";
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage {
     owner = "9999years";
     repo = "claude-mergetool";
     tag = "v${version}";
-    hash = "sha256-MqAtr7SxbarllzDgOWvzUooiRNf08aAVaLdZHJzMnRI=";
+    hash = "sha256-d+tOjybFwWgJyI2YbAn6TF1utb7fNHrTbGp7I4yQ8UQ=";
   };
 
-  cargoHash = "sha256-RawDKKx+O79+TnLZRdatEcNDd4vLzTqHF2w1/D5zPjA=";
+  cargoHash = "sha256-9YDILRyaWxqAmrAdQ2iDvTsn1VTFfFIpv0HMqi9U0q8=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
