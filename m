From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcey: 3.6.5 -> 3.9.5
Date: Mon, 28 Sep 2026 15:43:28 +0000
Message-ID: <567919.patch.d69d469014ac@nixpkgs.nixlore.dev>
In-Reply-To: <567919@nixpkgs.nixlore.dev>
References: <567919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567919/commits/d69d469014ac734dd5c5d964ca5eeaef0c533f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sourcey/package.nix b/pkgs/by-name/so/sourcey/package.nix
index 361dd0df7952..3c6c76f2ee50 100644
--- a/pkgs/by-name/so/sourcey/package.nix
+++ b/pkgs/by-name/so/sourcey/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "sourcey";
-  version = "3.6.5";
+  version = "3.9.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sourcey";
     repo = "sourcey";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l1MpeJKGlQfiLCtCNMlG6ZEDYYLTMIy+N9sddDkxKXc=";
+    hash = "sha256-VRVYn4bXTXzBgSv7H+9jU9QRQiV49v/1ncpepIBl1Q8=";
   };
 
-  npmDepsHash = "sha256-Wwa7//iSvBmLCogVqk8aAUX9kn9FZsndvX00JBoXI+0=";
+  npmDepsHash = "sha256-op6keSZAFnsvVwGqIMa8N+gZaxzywWg4uEVp9sAGQqs=";
 
   npmDepsFetcherVersion = 2;
 
