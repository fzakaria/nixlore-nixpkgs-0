From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csso-cli: 4.0.2 -> 5.0.5
Date: Sun, 15 Feb 2026 13:16:50 +0000
Message-ID: <490658.patch.9939b5f53241@nixpkgs.nixlore.dev>
In-Reply-To: <490658@nixpkgs.nixlore.dev>
References: <490658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490658/commits/9939b5f5324188477083c4b4474bba5b20fa874c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csso-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csso-cli/package.nix b/pkgs/by-name/cs/csso-cli/package.nix
index 45ef023cbe9c..0127b57bde2d 100644
--- a/pkgs/by-name/cs/csso-cli/package.nix
+++ b/pkgs/by-name/cs/csso-cli/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "csso-cli";
-  version = "4.0.2";
+  version = "5.0.5";
 
   src = fetchFromGitHub {
     owner = "css";
     repo = "csso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uPjRSBOFEl55gyObKEZMXGQ6eaQ3tBB48k5JgLGrbTw=";
+    hash = "sha256-EXdPgmqq35+8HWX0WcZsZF/XCDjFEAEStr36kwoWnWY=";
   };
 
-  npmDepsHash = "sha256-rGqj1vCswUfAQwM1Lk1qCWgUfzeefBONHeEn0NusOoc=";
+  npmDepsHash = "sha256-TMwQjk/LN1jlP9Mh5UsO0X19f4wEBhz6Wnha6NdqyNA=";
 
   dontNpmBuild = true;
 
