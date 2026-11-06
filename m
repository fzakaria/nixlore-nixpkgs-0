From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devtools-mcp: 0.10.6 -> 0.10.7
Date: Fri, 06 Nov 2026 15:42:25 +0000
Message-ID: <584059.patch.5773e1648ec6@nixpkgs.nixlore.dev>
In-Reply-To: <584059@nixpkgs.nixlore.dev>
References: <584059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584059/commits/5773e1648ec6cc01f62c1808f9961d63260e3bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-devtools-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
index 9196d438076f..3c8c163e9c76 100644
--- a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
+++ b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "firefox-devtools-mcp";
-  version = "0.10.6";
+  version = "0.10.7";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildNpmPackage (finalAttrs: {
     owner = "mozilla";
     repo = "firefox-devtools-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z3cxGgJia1QrYewLGjmVR1f6daZNI+K4qGFg3vYIN6M=";
+    hash = "sha256-B/BL2ou9l5wgAzvc0PiuMphYp/mRmw3c4bRsynugAKs=";
   };
 
-  npmDepsHash = "sha256-x6MnmMZPDQtBC2p7oL5p9yWlI9CkvvzoPB323OMCzv0=";
+  npmDepsHash = "sha256-tSufdG4ov8GCrB7bZmLpw78fJlc5qo7EKy4FikVy938=";
 
   nativeBuildInputs = [ makeWrapper ];
 
