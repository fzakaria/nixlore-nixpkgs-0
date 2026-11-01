From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unftp: 0.15.2 -> 0.16.0
Date: Sun, 01 Nov 2026 21:06:32 +0000
Message-ID: <581935.patch.e18733bf1956@nixpkgs.nixlore.dev>
In-Reply-To: <581935@nixpkgs.nixlore.dev>
References: <581935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581935/commits/e18733bf1956319a7f3d2c88ff08c22b5bdebe67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unftp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
index 59b456e791c1..fd67eb1831de 100644
--- a/pkgs/by-name/un/unftp/package.nix
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unftp";
-  version = "0.15.2";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "bolcom";
     repo = "unftp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/2IzVr3QQl7UV3WjG1bWntYdx2RXqKWrTkcwIBgnCsk=";
+    hash = "sha256-Z9Cse4/QO7uH46foL7lagtffZGhfZ24rS/yP3A9s9zU=";
   };
 
-  cargoHash = "sha256-2Mwp/bK0JFdCtCDkAAdpFpf8zxE0ueZNXTkZDaamGyg=";
+  cargoHash = "sha256-fR03iwfd5QZ3iU4jxYcQbVcgR+s+dUIRIIgHDt+n8EA=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
