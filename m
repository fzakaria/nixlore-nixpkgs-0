From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.10.7 -> 1.10.9
Date: Fri, 13 Feb 2026 01:17:09 +0000
Message-ID: <489976.patch.4e2cf986f73b@nixpkgs.nixlore.dev>
In-Reply-To: <489976@nixpkgs.nixlore.dev>
References: <489976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489976/commits/4e2cf986f73b433ec8e5dbbfacf693787be92ef1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.10.7...v1.10.9

Changelog: https://github.com/opentofu/opentofu/blob/v1.10.9/CHANGELOG.md

Not-cherry-picked-because: master is on v1.11.x
---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index f2f33b9301ff..f5adc7b4492c 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -15,13 +15,13 @@
 let
   package = buildGoModule rec {
     pname = "opentofu";
-    version = "1.10.7";
+    version = "1.10.9";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-aCNXOEYA+6pKBrGLf/u6RkLw5YbKJHbVPltZko3aGgs=";
+      hash = "sha256-cZ9S7ywAmYwGXp8z3u4mVTC6AQv5BYjSDnxw5Ql0wK4=";
     };
 
     vendorHash = "sha256-rOSl5WE1/WcgCVpcAOXVl8cBSxjrlG7fxzpRO/5i5GA=";
