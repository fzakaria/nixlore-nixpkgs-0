From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paq: 1.5.0 -> 2.0.0
Date: Sat, 03 Oct 2026 03:16:52 +0000
Message-ID: <569656.patch.d76af1a46145@nixpkgs.nixlore.dev>
In-Reply-To: <569656@nixpkgs.nixlore.dev>
References: <569656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569656/commits/d76af1a46145bde3b661b99b96227dc0bcadfc4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paq/package.nix b/pkgs/by-name/pa/paq/package.nix
index ef8ce99cabe8..477235d34cd8 100644
--- a/pkgs/by-name/pa/paq/package.nix
+++ b/pkgs/by-name/pa/paq/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "paq";
-  version = "1.5.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "gregl83";
     repo = "paq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KGUnbLmAqxhBoaxF2uaXeVsI0ykzpZNQmNpkZCjlg+Y=";
+    hash = "sha256-1kL3g28nxf6F9izJES4WSW8pdu/rqRhMo6WzOKo9zEI=";
   };
 
-  cargoHash = "sha256-wOu2f98Jbyr4j6sJ5J/gd3wAtzY6BcFI4PyWD+txGbM=";
+  cargoHash = "sha256-yolA1uoxhpExOF/hzN9EZeQuexoMaBkAza+5qw3lA04=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
