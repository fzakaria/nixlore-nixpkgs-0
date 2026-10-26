From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bed: 0.2.8 -> 0.2.9
Date: Mon, 26 Oct 2026 11:19:02 +0000
Message-ID: <579180.patch.bc2a50633b4e@nixpkgs.nixlore.dev>
In-Reply-To: <579180@nixpkgs.nixlore.dev>
References: <579180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579180/commits/bc2a50633b4ee6b6fa7352fb958b5da051e0cc2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bed/package.nix b/pkgs/by-name/be/bed/package.nix
index e4cc67ed4512..ef6d67eae377 100644
--- a/pkgs/by-name/be/bed/package.nix
+++ b/pkgs/by-name/be/bed/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bed";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "itchyny";
     repo = "bed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NXTQMyCI4PKaQPxZqklH03BEDMUrTCNtFUj2FNwIsNM=";
+    hash = "sha256-8AwMG52PVXeFUkj0I8XGk8t/+trVzcPFRUPr1Lbsh2E=";
   };
   vendorHash = "sha256-tp83T6V4HM7SgpZASMWnIoqgw/s/DhdJMsCu2C6OuTo=";
 
