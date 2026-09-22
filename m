From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-cli-mcp: 1.0.2 -> 1.1.0
Date: Tue, 22 Sep 2026 15:57:15 +0000
Message-ID: <565904.patch.3f4d8c0f9d45@nixpkgs.nixlore.dev>
In-Reply-To: <565904@nixpkgs.nixlore.dev>
References: <565904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565904/commits/3f4d8c0f9d45de4927da1a967bb850d747cfe4be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderbird-cli-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-cli-mcp/package.nix b/pkgs/by-name/th/thunderbird-cli-mcp/package.nix
index 2f721a15fa69..608e4c2fc639 100644
--- a/pkgs/by-name/th/thunderbird-cli-mcp/package.nix
+++ b/pkgs/by-name/th/thunderbird-cli-mcp/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "thunderbird-cli-mcp";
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
 
   npmWorkspace = "mcp";
-  npmDepsHash = "sha256-ixzfebmKITD1lnPNQq765S1f+i7xBTTWWdZoJOqY7qg=";
+  npmDepsHash = "sha256-1+VkzCrLZvL7XUxoK/AazwSR3yLqgZ4CGJwDAJ2e+5U=";
 
   # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
   postInstall = ''
