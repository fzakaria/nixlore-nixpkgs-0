From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.17.4 -> 0.17.5
Date: Thu, 26 Nov 2026 23:41:27 +0000
Message-ID: <593905.patch.dd0642d77af1@nixpkgs.nixlore.dev>
In-Reply-To: <593905@nixpkgs.nixlore.dev>
References: <593905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593905/commits/dd0642d77af1ffffa567b77ad43abd27e89e229c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.17.5/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 76f3de88aeed..bdab3c102319 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.17.4";
+  version = "0.17.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KELKb9ZE+f0VApAObUd8iFxlkdvEOsOKuokTWmhHcJY=";
+    hash = "sha256-JnfKWg/ti8Jyfbh0SQUTqFXhLI7A9T9NUyEkRAkPe9k=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-YIIpZBYIBDiP3icmboePO3S+RWNUFyeEMyNVonqxo64=";
+  npmDepsHash = "sha256-eH9qZ2ySDQ05WWVK5LpPuaUg8lpjvrIFRMe83l1D2EA=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
