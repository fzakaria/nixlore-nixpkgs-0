From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codesnap: 0.13.4 -> 0.14.0
Date: Thu, 08 Oct 2026 23:02:31 +0000
Message-ID: <571911.patch.6a2744011e83@nixpkgs.nixlore.dev>
In-Reply-To: <571911@nixpkgs.nixlore.dev>
References: <571911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571911/commits/6a2744011e83133874bc283e013a674bbefeb0c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codesnap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codesnap/package.nix b/pkgs/by-name/co/codesnap/package.nix
index 1c5f02c8b1ea..0c420b19846a 100644
--- a/pkgs/by-name/co/codesnap/package.nix
+++ b/pkgs/by-name/co/codesnap/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codesnap";
-  version = "0.13.4";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "codesnap-rs";
     repo = "codesnap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cMxXzLvnqsloKT7ixMlQnAq+ZempLeEzkWyWxG4jt9Y=";
+    hash = "sha256-AKFH6jJaanMj95kprRBORgj11fyTYt/esYHwmh1n2Vc=";
   };
 
-  cargoHash = "sha256-QMpncisumxF02lFQ8xsZiR5AYZVSHWlAuuFDg0ZoPtI=";
+  cargoHash = "sha256-TViU26OGiLqoyePfI/sG41sXaEOmG2cE+mYwp8pyuZY=";
 
   nativeBuildInputs = [ pkg-config ];
 
