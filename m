From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] kimai: 2.52.0 -> 2.55.0
Date: Mon, 25 May 2026 16:12:11 +0000
Message-ID: <524084.patch.00bcdc428d8b@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/00bcdc428d8bf8ef4daa34f4b3ec412bfa998da3
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[peathot@hotmail.com: correct vendorHash for NixOS 25.11]

(cherry picked from commit 0ae1562b4f9f3a71b19ac8cc0398f76bab52821d)
---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index ba8b0fb7b1b4..4b5d9084a7bf 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.52.0";
+  version = "2.55.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-lh+12X85MM3Efp2DUQ22itXnqnNzPzxqxQ1GNbDaaPQ=";
+    hash = "sha256-p4Y5hCWr5BVOGYUJtFJhhDftm+A/CWxbdBhPgOR1TcY=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-V3YRkafmCmUOFOgzEg6l08dDsASbhEby2m/pG6adA70=";
+  vendorHash = "sha256-KgJpeqaG0uPNiFCUbg8CLE9wL7gmOQB7d8ax56zVZNk=";
 
   composerNoPlugins = false;
 
