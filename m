From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] composer-require-checker: 4.24.0 -> 4.25.0
Date: Mon, 30 Nov 2026 11:18:58 +0000
Message-ID: <595517.patch.49a91aaabfe0@nixpkgs.nixlore.dev>
In-Reply-To: <595517@nixpkgs.nixlore.dev>
References: <595517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595517/commits/49a91aaabfe0919c964ac85ac91648c29de4d728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composer-require-checker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/composer-require-checker/package.nix b/pkgs/by-name/co/composer-require-checker/package.nix
index 8eef375c54b3..1d75b2cf15e4 100644
--- a/pkgs/by-name/co/composer-require-checker/package.nix
+++ b/pkgs/by-name/co/composer-require-checker/package.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "composer-require-checker";
-  version = "4.24.0";
+  version = "4.25.0";
 
   # Upstream no longer provides the composer.lock in their release artifact
   src = fetchgit {
     url = "https://github.com/maglnet/ComposerRequireChecker";
     tag = finalAttrs.version;
-    hash = "sha256-4oTS2WqaKULyZWLUo+NjhktTGaPq1CFwrfpqPavoyEo=";
+    hash = "sha256-ZZYp/bRsRT87+terJu9N/I4kFT/mvFzP5MwdC46+tqc=";
   };
 
-  vendorHash = "sha256-O28yytP2W93GjLeqCkxZWt3h/fjJTcC9aVaJ9dT57C0=";
+  vendorHash = "sha256-3iTQIPcd7DGLXWGJdBF51pM3Im8aWiHGcY6U0PMRa8o=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
