From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.18 -> 8.1.20
Date: Thu, 10 Dec 2026 05:27:29 +0000
Message-ID: <600169.patch.ec2ca148fd46@nixpkgs.nixlore.dev>
In-Reply-To: <600169@nixpkgs.nixlore.dev>
References: <600169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600169/commits/ec2ca148fd46bffc2fd70e817a4068a2cc505ea5
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.19
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.20
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 24c3fecf8caf..01431d5c2593 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.18";
+  version = "8.1.20";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tJIN9I/qp3fmArPXpUT+ByvM1dP4X5kVJZ88310rrE0=";
+    hash = "sha256-NkvZzUjD8KxiBgcsiIq5/D2JXfYFSUJ4BwQlQ28XAF4=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
