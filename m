From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] install-nothing: cleanup
Date: Sun, 08 Mar 2026 01:28:32 +0000
Message-ID: <497758.patch.95b9b8ca1e5f@nixpkgs.nixlore.dev>
In-Reply-To: <497758@nixpkgs.nixlore.dev>
References: <497758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497758/commits/95b9b8ca1e5ff9f07c3a29f2ddfec1a27f33e8c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/install-nothing/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/install-nothing/package.nix b/pkgs/by-name/in/install-nothing/package.nix
index 79a2ddc85780..501e15e5bc08 100644
--- a/pkgs/by-name/in/install-nothing/package.nix
+++ b/pkgs/by-name/in/install-nothing/package.nix
@@ -21,7 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
 
   passthru.updateScript = nix-update-script { };
 
