From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cliproxyapi: 8.0.48 -> 8.0.60
Date: Sun, 01 Nov 2026 06:25:05 +0000
Message-ID: <581661.patch.1c4991fc1c82@nixpkgs.nixlore.dev>
In-Reply-To: <581661@nixpkgs.nixlore.dev>
References: <581661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581661/commits/1c4991fc1c826d51fa5f8dd4d1a69d05a5207314
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.49
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.50
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.51
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.52
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.53
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.54
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.55
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.56
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.57
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.58
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.59
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.60
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 4b1f9fc9dd0d..7bcdbef2052d 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,16 +11,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.0.48";
+  version = "8.0.60";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BD/FxJWgY9WzPtXb8z2RtLrrL4s8Wj/6ny0VM13ON/w=";
+    hash = "sha256-ymoQXO/1/Ig7adZKoABaTC33p6J5I2JkJSdKT/Bzlrk=";
   };
 
-  vendorHash = "sha256-yMO0DdE0pjtFxWaQXV17enV8u0KA5fIUbE8Gui/RvWU=";
+  vendorHash = "sha256-02Qqrs9lQ0kE+Tnk/SWvlkLXGSh8RQPxRawFZogRYNc=";
 
   subPackages = [ "cmd/server" ];
 
