From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.grumphp: 2.26.0 -> 2.27.2
Date: Sun, 29 Nov 2026 12:30:11 +0000
Message-ID: <595016.patch.6959b6bfb7f1@nixpkgs.nixlore.dev>
In-Reply-To: <595016@nixpkgs.nixlore.dev>
References: <595016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595016/commits/6959b6bfb7f116f13598f9ed4e16adaaf1e5424e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d41669927314c4dc238a709c12e0afdf4a926b2)
---
 pkgs/development/php-packages/grumphp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index 679ec29839e0..e8d6f0e9f3d6 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "grumphp";
-  version = "2.26.0";
+  version = "2.27.2";
 
   src = fetchFromGitHub {
     owner = "phpro";
     repo = "grumphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nd8Iy5PISYjLjKbQhEJUAQStLQi2aXUFaDW7hPFUfLs=";
+    hash = "sha256-rHYfQFAiwZ6N3ra3BFNaPIidX7p3884n/lsKePlLZU0=";
   };
 
-  vendorHash = "sha256-lnxBr18nC1g9AE4inMglKxQ+5x1ZAUjzBhhOqzutPbw=";
+  vendorHash = "sha256-yowBQX0xLL1+pS3Yqut9wu5ES1lNux8lWShNS8bTtGA=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
