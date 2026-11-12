From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.0.61 -> 8.0.67
Date: Thu, 12 Nov 2026 16:32:52 +0000
Message-ID: <587265.patch.4829cf9c7e51@nixpkgs.nixlore.dev>
In-Reply-To: <587265@nixpkgs.nixlore.dev>
References: <587265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587265/commits/4829cf9c7e519c551dd98df348d09d48cfb44e56
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.62
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.63
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.64
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.65
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.66
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.67

vendorHash is unchanged: go.mod and go.sum are identical between the two tags.

Assisted-by: Pi (gpt-5.6-sol)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 50bb6784ffef..9ce13bbb9b5b 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.0.61";
+  version = "8.0.67";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2HzeO70Y9j954ppdW/fFupQQJe+g8xYSqopOPRqIWNc=";
+    hash = "sha256-njk9i5JbHvJ3lTB7Bn0wTxFtmcJ5MEokgdOHNhzDPPY=";
   };
 
   vendorHash = "sha256-02Qqrs9lQ0kE+Tnk/SWvlkLXGSh8RQPxRawFZogRYNc=";
