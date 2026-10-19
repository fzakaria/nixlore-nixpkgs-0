From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk-rs: 0.10.1 -> 0.10.2
Date: Mon, 19 Oct 2026 04:44:07 +0000
Message-ID: <575842.patch.9d81387ae3e8@nixpkgs.nixlore.dev>
In-Reply-To: <575842@nixpkgs.nixlore.dev>
References: <575842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575842/commits/9d81387ae3e851ba061fda2fb996025bf2e9baad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurk-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index 12158c125d87..ca85b78132cc 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gurk-rs";
-  version = "0.10.1";
+  version = "0.10.2";
 
   __structuredAttrs = true;
 
@@ -22,14 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "boxdot";
     repo = "gurk-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H2pWF5cYpcYJaIRhghkyHspQlil3vxN+T1Bwa0NGMhU=";
+    hash = "sha256-qJOmuwctXDm6kSQOfx4j6Vu/nfcJg7vX+zPr1RgtidE=";
   };
 
   postPatch = ''
     rm .cargo/config.toml
   '';
 
-  cargoHash = "sha256-m1AMNLBHZ1DGLgou3gLKhpkR8tQqUanpwSVAyfLnghQ=";
+  cargoHash = "sha256-HbqFWiRMx21OA5gLUjHDav01Kbd6lCD6ODd22hNZpDw=";
 
   nativeBuildInputs = [
     protobuf
