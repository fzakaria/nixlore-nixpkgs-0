From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-11-12T00-00-00Z -> 2026-12-07T07-00-00Z
Date: Mon, 07 Dec 2026 11:31:19 +0000
Message-ID: <598722.patch.971ed95cddaf@nixpkgs.nixlore.dev>
In-Reply-To: <598722@nixpkgs.nixlore.dev>
References: <598722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598722/commits/971ed95cddaf5e012aa64b5113cc2200840ad98c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index dd70fa0822fb..ec526a0fce6f 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -36,16 +36,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-11-12T00-00-00Z";
+  version = "2026-12-07T07-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "silo";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-29Mm2gvnZEZ71Ib0hP8hMGmpn7EiWu7KnMVPj1sJP8U=";
+    hash = "sha256-3gnlS2e/LAugPGBy+8wDKnSECe8wyWvgdsChuCPsTNQ=";
   };
 
-  vendorHash = "sha256-OuyZPq8bgg7hOJOymbZX9536KAaCUvQ4N1GkqbhbkZE=";
+  vendorHash = "sha256-ULYF41hcca/8ojeACplLo+ZxMgu4Ydt5IbPw+8gJNlY=";
 
   subPackages = [ "." ];
 
