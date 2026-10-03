From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoy: 3.0.1 -> 3.0.2
Date: Sat, 03 Oct 2026 18:15:28 +0000
Message-ID: <569916.patch.7ba0f4c5bb36@nixpkgs.nixlore.dev>
In-Reply-To: <569916@nixpkgs.nixlore.dev>
References: <569916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569916/commits/7ba0f4c5bb36cd0a4ed5d8139d4d568ffd2d17ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index e584cff6aac8..4ec991e0d387 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ahoy";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "ahoy-cli";
     repo = "ahoy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zHtM9B7+hRe4GVUY58j8iW1OXzBrkiny5kclLjuVutw=";
+    hash = "sha256-NYnD+lSRAPrLUdY28L3YMUIy9jZFhGbsP3S60KH31Y4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/v2";
