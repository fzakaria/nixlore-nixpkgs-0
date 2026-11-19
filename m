From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radar: 1.20.2 -> 1.21.0
Date: Thu, 19 Nov 2026 22:35:29 +0000
Message-ID: <590639.patch.473be5fbe55d@nixpkgs.nixlore.dev>
In-Reply-To: <590639@nixpkgs.nixlore.dev>
References: <590639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590639/commits/473be5fbe55d25c36c8dfad710def35b3f36a234
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skyhook-io/radar/releases/tag/v1.21.0
---
 pkgs/by-name/ra/radar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
index 91ed73bc6eac..703f013a0679 100644
--- a/pkgs/by-name/ra/radar/package.nix
+++ b/pkgs/by-name/ra/radar/package.nix
@@ -9,20 +9,20 @@
   nix-update-script,
 }:
 let
-  version = "1.20.2";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "skyhook-io";
     repo = "radar";
     tag = "v${version}";
-    hash = "sha256-QspUiCQXun+e/uBn/ortXwIN/G1omi4HZ11MjOm2tdU=";
+    hash = "sha256-ph5BlKowY4KFs7sbr41UoJKkVb7AbftdGE8uGYaJk2s=";
   };
 
   frontend = buildNpmPackage {
     pname = "radar-web";
     inherit version src;
 
-    npmDepsHash = "sha256-JX2Zzz2Lbwp5Td2EjR3o4SFfBWf2ulvA0d03LJG5zf4=";
+    npmDepsHash = "sha256-rjYw5mveqCmxUoce4d/6gt3q9AlSxeSGpjuHsaWGAdk=";
     npmDepsFetcherVersion = 2;
 
     npmWorkspace = "web";
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-hO1eNsT7GytccPr9mI3ZXihe3Es1jzml/Gmx/FOhDas=";
+  vendorHash = "sha256-GsOiggDPrTkDfh7JOmzTRr0oEigUSbH7WKPY5VVH8gU=";
 
   subPackages = [ "cmd/explorer" ];
 
