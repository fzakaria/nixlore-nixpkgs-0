From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.13.10 -> 1.13.11
Date: Mon, 30 Nov 2026 23:55:45 +0000
Message-ID: <595861.patch.1f5dca4a8aba@nixpkgs.nixlore.dev>
In-Reply-To: <595861@nixpkgs.nixlore.dev>
References: <595861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595861/commits/1f5dca4a8aba2838254f1270ec5ff8469c1b9586
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.13.10...v1.13.11

Changelog: https://github.com/opentofu/opentofu/blob/v1.13.11/CHANGELOG.md
(cherry picked from commit f9afda39c4358ebbbdfbf71fbf99d9707de30069)
---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 9d8f607f245e..9186c35151f0 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,13 +16,13 @@
 let
   package = buildGoModule (finalAttrs: {
     pname = "opentofu";
-    version = "1.13.10";
+    version = "1.13.11";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-hMg5nNIKu3TKdfwjsEL+6HACFG+HZ/ckoRdetiFzHyc=";
+      hash = "sha256-4Chc/JwbuB244bPHdP2yGqNId2aERPvZQNEKQP/4yU0=";
     };
 
     vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
