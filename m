From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koffan: 2.14.1 -> 2.15.0
Date: Thu, 08 Oct 2026 22:50:36 +0000
Message-ID: <571907.patch.61666a7f84a2@nixpkgs.nixlore.dev>
In-Reply-To: <571907@nixpkgs.nixlore.dev>
References: <571907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571907/commits/61666a7f84a20a4e3d08a98d6672be1fcf19939d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koffan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koffan/package.nix b/pkgs/by-name/ko/koffan/package.nix
index 3617784001f4..a89c2437e6d0 100644
--- a/pkgs/by-name/ko/koffan/package.nix
+++ b/pkgs/by-name/ko/koffan/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "koffan";
-  version = "2.14.1";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "PanSalut";
     repo = "Koffan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ve0H3zm7Hp0cG015Z+JkcGTmp9IGwy5zJCCPqxzhssA=";
+    hash = "sha256-GusCOYqYDH13EhD23DKvFX08D57BWeN9CH046DxfnSI=";
   };
 
   vendorHash = "sha256-qVZOnA5yA8/CQ2T56i+SViPuj7y66zcss0jZOpnx/GU=";
