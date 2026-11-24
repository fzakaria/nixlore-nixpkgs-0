From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.170.0 -> 0.170.1
Date: Tue, 24 Nov 2026 08:52:27 +0000
Message-ID: <592490.patch.77a5e7908421@nixpkgs.nixlore.dev>
In-Reply-To: <592490@nixpkgs.nixlore.dev>
References: <592490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592490/commits/77a5e7908421adc3dfddd2819610a6c1585bc382
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gohugoio/hugo/compare/v0.170.0...v0.170.1

Changelog: https://github.com/gohugoio/hugo/releases/tag/v0.170.1
---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 085a235c0ddb..0c722b8f7078 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.170.0";
+  version = "0.170.1";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jLREJfdGUQkrhYu7UEEpyOy1JYFrHaOXyWf59s40hAA=";
+    hash = "sha256-1zE/qVOWdLvxAFiRBLyTPVC/WQCmBNO+55aOO4m4Y0s=";
   };
 
-  vendorHash = "sha256-J3XAXt/YprXvAIdZuTzPGwYE3Si/y/uYR67WRF45s7o=";
+  vendorHash = "sha256-/V+JOA9TioksRWouV34Shf2PWX0+t4D1qfAetUghkGg=";
 
   checkFlags =
     let
