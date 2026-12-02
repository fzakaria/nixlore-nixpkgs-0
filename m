From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogup: 1.10.5 -> 1.11.0
Date: Wed, 02 Dec 2026 03:48:35 +0000
Message-ID: <596406.patch.5cf4109e23c1@nixpkgs.nixlore.dev>
In-Reply-To: <596406@nixpkgs.nixlore.dev>
References: <596406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596406/commits/5cf4109e23c13c28c9ff0afbbcfaaab2f3e060ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 656b76ec53a99138d738219f22ed17fee04b44e2)
---
 pkgs/by-name/go/gogup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
index acb23bb1ae7f..b20046501bd0 100644
--- a/pkgs/by-name/go/gogup/package.nix
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogup";
-  version = "1.10.5";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "nao1215";
     repo = "gup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vvSbIEeWrvbX75OEaxnBqDJHuOMKfR7DF61h4nW5hYw=";
+    hash = "sha256-RiKlUk+VAyX3MtOsQmMxLNzfhK10M3/X+dveBLF+OrM=";
   };
 
   vendorHash = "sha256-Ix+wzomD6udHKJgKXbC9MSBE7mokyWkomWcvZL+6pA0=";
