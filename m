From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack-cli: 1.0.0 -> 1.1.0
Date: Wed, 02 Dec 2026 13:33:22 +0000
Message-ID: <596606.patch.d4818f42a528@nixpkgs.nixlore.dev>
In-Reply-To: <596606@nixpkgs.nixlore.dev>
References: <596606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596606/commits/d4818f42a5283af036f26022d570e69693b77c3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtrack-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/youtrack-cli/package.nix b/pkgs/by-name/yo/youtrack-cli/package.nix
index 59f745a5c601..1ea98fb2581d 100644
--- a/pkgs/by-name/yo/youtrack-cli/package.nix
+++ b/pkgs/by-name/yo/youtrack-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "youtrack-cli";
-  version = "1.0.0";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "JetBrains";
     repo = "youtrack-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b4dcorFZLR2WwpgINlEs0PCZIGcdv8UvsJcRZux815c=";
+    hash = "sha256-cYQUcqtE0T9vW0yUJFMI5oBSTvaXBZ6VYwiJ0Xv7ejc=";
   };
 
-  vendorHash = "sha256-Kjoq3AdBQE2rPvpljlcQPE1z5N8OqYqZkrajsWGPHKg=";
+  vendorHash = "sha256-EcJdmXym4wtmx+CKGJ3MOgH7ohHm57seENLMIR/KzjY=";
 
   subPackages = [ "." ];
 
