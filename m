From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-oss: 2.28.2 -> 2.28.3
Date: Thu, 26 Nov 2026 23:46:02 +0000
Message-ID: <593909.patch.a52a60078c18@nixpkgs.nixlore.dev>
In-Reply-To: <593909@nixpkgs.nixlore.dev>
References: <593909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593909/commits/a52a60078c18ee56061c5c3ae70b9dd5a59decf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drone/package.nix b/pkgs/by-name/dr/drone/package.nix
index e3156c5938c6..e290afd9e8a7 100644
--- a/pkgs/by-name/dr/drone/package.nix
+++ b/pkgs/by-name/dr/drone/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "drone.io${lib.optionalString (!enableUnfree) "-oss"}";
-  version = "2.28.2";
+  version = "2.28.3";
 
   src = fetchFromGitHub {
     owner = "harness";
     repo = "harness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jKM+jET6dsMe5+QRDKIHA40OOHb/nZmli3owaDB7IvU=";
+    hash = "sha256-PPYsVosLcyFpTrQXiEyEIjgPaR/3DVTswr21MiMJm0o=";
   };
 
   vendorHash = "sha256-BHfuQ4bloqvdqHK4HSlzHVd9r0yhGkWqLY0XZazwiZQ=";
