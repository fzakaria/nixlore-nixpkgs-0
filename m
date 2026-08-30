From: "Patrick Rauscher" <prauscher@prauscher.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_wmbus: activate doInstallCheck
Date: Sun, 30 Aug 2026 15:36:32 +0000
Message-ID: <558086.patch.6d547ca05516@nixpkgs.nixlore.dev>
In-Reply-To: <558086@nixpkgs.nixlore.dev>
References: <558086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558086/commits/6d547ca05516ea40ab8e578d178c031ef2f52db5
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_wmbus/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
index 0d49843d11bd..dbd81a065518 100644
--- a/pkgs/by-name/rt/rtl_wmbus/package.nix
+++ b/pkgs/by-name/rt/rtl_wmbus/package.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = false;
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
 
   passthru.updateScript = nix-update-script { };
 
