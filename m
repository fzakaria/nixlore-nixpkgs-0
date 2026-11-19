From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py-spy: 0.4.2 -> 0.4.4
Date: Thu, 19 Nov 2026 23:30:50 +0000
Message-ID: <590661.patch.a80b2e3a0b64@nixpkgs.nixlore.dev>
In-Reply-To: <590661@nixpkgs.nixlore.dev>
References: <590661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590661/commits/a80b2e3a0b647f6385ec495e8a7344773fa41e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py-spy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/py-spy/package.nix b/pkgs/by-name/py/py-spy/package.nix
index f6f00ab87341..489e091b214c 100644
--- a/pkgs/by-name/py/py-spy/package.nix
+++ b/pkgs/by-name/py/py-spy/package.nix
@@ -24,17 +24,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "py-spy";
-  version = "0.4.2";
+  version = "0.4.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "benfred";
     repo = "py-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5T6R2Neslw8rNYWJbXncLH78kH1o42fR6kidhip6/Bg=";
+    hash = "sha256-zvdhdcnSF2s14VOAELf6U7x4A46tCFMjmAvJKy1Ytf8=";
   };
 
-  cargoHash = "sha256-ZhtQjX15pZe3CM898LBj/79kXa6ESgPOSFkNghq0Ywo=";
+  cargoHash = "sha256-2syTneviYPr72qAyVqX3on0rgjzoHaoOKZJW7OA3lts=";
 
   buildFeatures = lib.optionals supportsUnwind [
     "unwind"
