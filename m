From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turtle-build: 0.5.15 -> 0.5.16
Date: Mon, 09 Nov 2026 19:49:45 +0000
Message-ID: <585665.patch.8309f8a282ad@nixpkgs.nixlore.dev>
In-Reply-To: <585665@nixpkgs.nixlore.dev>
References: <585665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585665/commits/8309f8a282ad309ebaaec02ba327123ec4bcc4cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turtle-build/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turtle-build/package.nix b/pkgs/by-name/tu/turtle-build/package.nix
index db0679d72fb9..d84c12266893 100644
--- a/pkgs/by-name/tu/turtle-build/package.nix
+++ b/pkgs/by-name/tu/turtle-build/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turtle-build";
-  version = "0.5.15";
+  version = "0.5.16";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "turtle-build";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9zCAZHG7GtVvOb+7Sva76VoRLg2ZzlJy77Xa17Mjclw=";
+    hash = "sha256-2B9QfOIS5a8YFh5DNvw4FdHQz3fQ15lqb/2b/1cUk3M=";
   };
 
-  cargoHash = "sha256-+blVNeolxnrf5hHk7ob6dXccfq28+Z1N/caPLILMlhU=";
+  cargoHash = "sha256-/7uEbYjIBY5ggK+iLADz7mEp1ZfLR84jN1jMBWxYiKU=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
