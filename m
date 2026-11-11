From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-spice: 0.31.2 -> 0.33.0
Date: Wed, 11 Nov 2026 19:59:44 +0000
Message-ID: <586885.patch.6ab6abc29d54@nixpkgs.nixlore.dev>
In-Reply-To: <586885@nixpkgs.nixlore.dev>
References: <586885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586885/commits/6ab6abc29d54a3489ca9b98011c6ab8b209e215d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-spice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index a0bee176b0a9..97efceff1df6 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-spice";
-  version = "0.31.2";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "abhinav";
     repo = "git-spice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0f7n27oSz6a3piaXA4jj7UWgS6Vl4WzRkHh5VAF3tGo=";
+    hash = "sha256-68kVli8C/OQ90rOVkF61Q2D8+l/Ca8AMNfxNnWwcN8A=";
   };
 
-  vendorHash = "sha256-xcU0B+ju1f/JfNVKpXkIy5SO9rd3O9Nl0FizW3kVgI0=";
+  vendorHash = "sha256-6Tb5uJkkco4B3Ri6ngL1Uc3G55SbzQc4rZlmIUr5Slg=";
 
   subPackages = [ "." ];
 
