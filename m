From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifly: 0.10.0 -> 0.11.0
Date: Fri, 16 Oct 2026 17:13:00 +0000
Message-ID: <574915.patch.af1ba0a4b559@nixpkgs.nixlore.dev>
In-Reply-To: <574915@nixpkgs.nixlore.dev>
References: <574915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574915/commits/af1ba0a4b559f250026885d9569a0230ea9744ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unifly/package.nix b/pkgs/by-name/un/unifly/package.nix
index 360272753ef9..e8a68d67171a 100644
--- a/pkgs/by-name/un/unifly/package.nix
+++ b/pkgs/by-name/un/unifly/package.nix
@@ -15,13 +15,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "unifly";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "hyperb1iss";
     repo = "unifly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M8bLBa7qyWYKdDghrLSA+HPzGQ4WmllryBA+p77xK40=";
+    hash = "sha256-qIg97XAO1RY5byWd5wL++tJgtBPdS3F0Zv2u9CwivJs=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ dbus ];
 
-  cargoHash = "sha256-bO+wfKuG/LERbe/prjqo+t5SuwcvI7daxrJIKdK9Gxw=";
+  cargoHash = "sha256-thwBO1FgTG+5DH/1xdnYbiBpnf8qrgswCTm4AdY2dzg=";
 
   doCheck = false;
   doInstallCheck = true;
