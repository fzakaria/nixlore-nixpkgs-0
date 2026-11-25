From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-rabbit: 2.1.5 -> 2.6.1
Date: Wed, 25 Nov 2026 09:11:06 +0000
Message-ID: <592948.patch.06234f99fd41@nixpkgs.nixlore.dev>
In-Reply-To: <592948@nixpkgs.nixlore.dev>
References: <592948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592948/commits/06234f99fd41a0ba38365dbaec93d11bcacc501c
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tahul/space-rabbit/compare/v2.1.5...v2.6.1

Changelog: https://github.com/tahul/space-rabbit/releases/tag/v2.6.1
---
 pkgs/by-name/sp/space-rabbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/space-rabbit/package.nix b/pkgs/by-name/sp/space-rabbit/package.nix
index a978613825c5..49ffcf5f3b72 100644
--- a/pkgs/by-name/sp/space-rabbit/package.nix
+++ b/pkgs/by-name/sp/space-rabbit/package.nix
@@ -10,13 +10,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "space-rabbit";
-  version = "2.1.5";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "tahul";
     repo = "space-rabbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RGA0/BiMoDnIqD3gr+jxBthny1+BKlVUC6hs7rrApyY=";
+    hash = "sha256-WvHDR5cg997EyVtXvh/VS+KQFXZWQJY26ttKWnshzIA=";
   };
 
   nativeBuildInputs = [
