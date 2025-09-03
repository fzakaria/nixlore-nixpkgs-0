From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.9.1 -> 1.9.4
Date: Wed, 03 Sep 2025 21:20:34 +0000
Message-ID: <439980.patch.6f93e57ff7cd@nixpkgs.nixlore.dev>
In-Reply-To: <439980@nixpkgs.nixlore.dev>
References: <439980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439980/commits/6f93e57ff7cd01107bea8c15aedf7406882f9be7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.9.1...v1.9.4

Changelog: https://github.com/opentofu/opentofu/blob/v1.9.4/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 6c7c2792d443..348f81d83f2a 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -15,16 +15,16 @@
 let
   package = buildGoModule rec {
     pname = "opentofu";
-    version = "1.9.1";
+    version = "1.9.4";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-YZMv17fnvzgzm35MXFkvMc5JAuPnyapa41H8Ob4t88c=";
+      hash = "sha256-tJayHLxaVRpML2PUcjHGpypgYqCP+USwd8t3yGWWh6c=";
     };
 
-    vendorHash = "sha256-avfyMwYv8nKLCUHSExsPvYQrt9sMKZNPHFB/YFGQs2s=";
+    vendorHash = "sha256-L8InAfOCgz0qFIkCBjqS3dS+xOun9wpV52kYAvNgdR4=";
     ldflags = [
       "-s"
       "-w"
