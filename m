From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.14.2 -> 5.14.3
Date: Wed, 19 Nov 2025 03:00:55 +0000
Message-ID: <463072.patch.6a4107046298@nixpkgs.nixlore.dev>
In-Reply-To: <463072@nixpkgs.nixlore.dev>
References: <463072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463072/commits/6a4107046298f12357b1148d668c3ebd49b5fcee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 5328e6fb53ea..5e27d5ce4727 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wallutils";
-  version = "5.14.2";
+  version = "5.14.3";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mcleLQIBG8L5cpA4QYZpDsBdZbJlyDx7XXwDtAV4sjU=";
+    hash = "sha256-35JkZa7ihz0vgHwEagIkP7xTd6wLLRqSaeySJY1/Dw8=";
   };
 
   vendorHash = null;
