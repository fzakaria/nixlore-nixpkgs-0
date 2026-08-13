From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal_capi: 0.2.5 -> 0.2.6
Date: Thu, 13 Aug 2026 19:27:07 +0000
Message-ID: <552383.patch.7736d22f6461@nixpkgs.nixlore.dev>
In-Reply-To: <552383@nixpkgs.nixlore.dev>
References: <552383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552383/commits/7736d22f64613694319126827130387d5413d704
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal_capi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal_capi/package.nix b/pkgs/by-name/te/temporal_capi/package.nix
index a5a7fc7a7d2d..310c3e75a465 100644
--- a/pkgs/by-name/te/temporal_capi/package.nix
+++ b/pkgs/by-name/te/temporal_capi/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "temporal_capi";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "boa-dev";
     repo = "temporal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A4bxwyIBMvMH0YvZJSr5K2J390RulZZny7Ghh7pIG78=";
+    hash = "sha256-nKE5n/ingB/+sEPJvpUQVsjCn+4/EPpcfZAM91CCZDE=";
   };
 
-  cargoHash = "sha256-u/ZpbSpwJBC0Z+yxlUwWOq23GaUSEr0Tqk30nSimGuY=";
+  cargoHash = "sha256-sE4I1TW6XEgdqcPL0kRHQ+usb1UYIvbf8ujpJHu4LXo=";
 
   postPatch = ''
     # Force crate-type to include staticlib
