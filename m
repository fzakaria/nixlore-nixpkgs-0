From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.0.41 -> 8.0.48
Date: Sat, 31 Oct 2026 13:36:16 +0000
Message-ID: <581406.patch.09302e974120@nixpkgs.nixlore.dev>
In-Reply-To: <581406@nixpkgs.nixlore.dev>
References: <581406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581406/commits/09302e9741207c21dd626a5b607aabebcd813410
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.42
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.43
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.44
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.45
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.46
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.47
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.48

vendorHash is unchanged: go.sum and the vendored modules are identical between
the two tags, only github.com/miekg/dns moved from an indirect to a direct
requirement.

Assisted-by: Pi (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 31e37aac4024..48a655d3ec7f 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.0.41";
+  version = "8.0.48";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-arwHtMDM3OqPGnZmef2qsDqqKjvhJikG/5JLFZ6CCF8=";
+    hash = "sha256-BD/FxJWgY9WzPtXb8z2RtLrrL4s8Wj/6ny0VM13ON/w=";
   };
 
   vendorHash = "sha256-yMO0DdE0pjtFxWaQXV17enV8u0KA5fIUbE8Gui/RvWU=";
