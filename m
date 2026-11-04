From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghtkn: 0.4.2 -> 0.4.3
Date: Wed, 04 Nov 2026 14:09:29 +0000
Message-ID: <583195.patch.0b0b7e682075@nixpkgs.nixlore.dev>
In-Reply-To: <583195@nixpkgs.nixlore.dev>
References: <583195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583195/commits/0b0b7e682075362370d7127d38c9ce329e1a9cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghtkn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghtkn/package.nix b/pkgs/by-name/gh/ghtkn/package.nix
index d0df8943328c..b67465e38fdd 100644
--- a/pkgs/by-name/gh/ghtkn/package.nix
+++ b/pkgs/by-name/gh/ghtkn/package.nix
@@ -10,14 +10,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ghtkn";
-  version = "0.4.2";
+  version = "0.4.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "ghtkn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qRlS/osV2K6p51qj2CCONB5qdy+plMjMBwE7klHiPOE=";
+    hash = "sha256-G4oM14ErcRp3c0V9fN1XK/kIwPFepZQdLxwDzt3+J7E=";
   };
 
   vendorHash = "sha256-AGoHsstyvCxe0i2xzwdTLvWGtl2x6z0gn6aQlbA4KBA=";
