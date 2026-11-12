From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] render-cli: 2.24.0 -> 2.38.0
Date: Thu, 12 Nov 2026 06:33:07 +0000
Message-ID: <587046.patch.c2ee9776a8e4@nixpkgs.nixlore.dev>
In-Reply-To: <587046@nixpkgs.nixlore.dev>
References: <587046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587046/commits/c2ee9776a8e479440c8f65f7de1b5decaa35ea76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/render-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/render-cli/package.nix b/pkgs/by-name/re/render-cli/package.nix
index fae1f6160d02..44395a3498e6 100644
--- a/pkgs/by-name/re/render-cli/package.nix
+++ b/pkgs/by-name/re/render-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "render-cli";
-  version = "2.24.0";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "render-oss";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-n0umMoIhJsWYliqt6ABjR13DAeIceI946nfCpQ26yOw=";
+    hash = "sha256-NUFuqXCz1kHWiBJ/5eXXkKmHsM5QzbanI7RyN/OXA1k=";
   };
 
-  vendorHash = "sha256-VIIRQ6Vq5UjLlbWc4BbUi48FMpOhx7ZeHezSKe/Houc=";
+  vendorHash = "sha256-mZph3zL/07xns7eRoRB/G2j0RRrRSmttVlJqp9hUhXw=";
 
   # Tests require network access
   doCheck = false;
