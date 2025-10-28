From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doxx: cleanup
Date: Tue, 28 Oct 2025 20:15:09 +0000
Message-ID: <456564.patch.23d2c8f52992@nixpkgs.nixlore.dev>
In-Reply-To: <456564@nixpkgs.nixlore.dev>
References: <456564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456564/commits/23d2c8f52992afbb65f52bc083cc94f937843f2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
index 077635e91724..b12464d65a31 100644
--- a/pkgs/by-name/do/doxx/package.nix
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm $out/bin/generate_test_docs
   '';
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   passthru.updateScript = nix-update-script { };
 
