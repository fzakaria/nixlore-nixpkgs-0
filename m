From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: 2.3.0 -> 3.0.0-gamma
Date: Wed, 11 Mar 2026 22:19:14 +0000
Message-ID: <499055.patch.7e164e5837ce@nixpkgs.nixlore.dev>
In-Reply-To: <499055@nixpkgs.nixlore.dev>
References: <499055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499055/commits/7e164e5837cecaaacf3c5d15e97a25e7352d6af2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 177f98179091..48c4ee569b5d 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "2.3.0";
+  version = "3.0.0-gamma";
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZVTDbJ5RPgQeB4ntnNQcbbWquPFL7q4WYyQ5ihCVB64=";
+    hash = "sha256-2ltG/WnMxuNTqxQeH0JovrPwAnqXKAfAnZaOpFUIWm4=";
   };
 
-  cargoHash = "sha256-hEILrjIJK/8CrQv5QcHu+AtPV7KcPdmw6422MyNoPwo=";
+  cargoHash = "sha256-3gjGRDcZWd1Sm7ydmiFPx5Dp/AIgkHe5zgVcqkt2Zlg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
