From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-cli: 1.0.2 -> 1.1.0
Date: Tue, 22 Sep 2026 15:52:58 +0000
Message-ID: <565902.patch.d6a785f5fd2c@nixpkgs.nixlore.dev>
In-Reply-To: <565902@nixpkgs.nixlore.dev>
References: <565902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565902/commits/d6a785f5fd2cbee8f3d284abfe54af4c0dddde59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderbird-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-cli/package.nix b/pkgs/by-name/th/thunderbird-cli/package.nix
index 65e0b4b5e451..96c8fc1e0368 100644
--- a/pkgs/by-name/th/thunderbird-cli/package.nix
+++ b/pkgs/by-name/th/thunderbird-cli/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "thunderbird-cli";
-  version = "1.0.2";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -15,14 +15,14 @@ buildNpmPackage (finalAttrs: {
     owner = "vitalio-sh";
     repo = "thunderbird-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jtIXOHjijFkwdh5FWrqdSfEwbEmWQud8Qr2jsTEwJts=";
+    hash = "sha256-WSbczKPxTyaSqYeI8WYKpo983sfJWa7QCYbElMetUqY=";
   };
 
   forceEmptyCache = true;
   dontNpmBuild = true;
 
   npmWorkspace = "cli";
-  npmDepsHash = "sha256-ixzfebmKITD1lnPNQq765S1f+i7xBTTWWdZoJOqY7qg=";
+  npmDepsHash = "sha256-1+VkzCrLZvL7XUxoK/AazwSR3yLqgZ4CGJwDAJ2e+5U=";
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
   postInstall = ''
