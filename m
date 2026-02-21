From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] websurfx: 1.24.47 -> 1.24.48
Date: Sat, 21 Feb 2026 04:26:39 +0000
Message-ID: <492663.patch.3888c0f8fbb6@nixpkgs.nixlore.dev>
In-Reply-To: <492663@nixpkgs.nixlore.dev>
References: <492663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492663/commits/3888c0f8fbb6666c8afcfee847b423ea9b54c127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/websurfx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
index 825d7d43a640..020b9e9da134 100644
--- a/pkgs/by-name/we/websurfx/package.nix
+++ b/pkgs/by-name/we/websurfx/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "websurfx";
-  version = "1.24.47";
+  version = "1.24.48";
 
   src = fetchFromGitHub {
     owner = "neon-mmd";
     repo = "websurfx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CIGq1uQl5RcxzoX7mnruFDNlgP5RlVLT6/e2ClGaQGE=";
+    hash = "sha256-Fpw8zXku9Gw62jKek/3ou7ykuoTvmiVIzWk5BqYRF5E=";
   };
 
   cargoHash = "sha256-8zp8qsD2D9wSaeXY2JQuP4evXFDASOwMeOYe3HbHYp4=";
