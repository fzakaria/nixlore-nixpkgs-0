From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-gopass: 1.17.5 -> 1.17.6
Date: Mon, 07 Dec 2026 03:37:59 +0000
Message-ID: <598580.patch.87fd994f1c7e@nixpkgs.nixlore.dev>
In-Reply-To: <598580@nixpkgs.nixlore.dev>
References: <598580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598580/commits/87fd994f1c7ec9f173f4537d4d658a9feddb2049
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
index 5b4af5d9f851..b3cc43d8f2a9 100644
--- a/pkgs/by-name/gi/git-credential-gopass/package.nix
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-gopass";
-  version = "1.17.5";
+  version = "1.17.6";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "git-credential-gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MyzjlpBSOVlyIP3+4KiDxUWaTU1RpiURPya0lL3LRV4=";
+    hash = "sha256-iWWpYP11wLfrUTe/zC7NgdYUL/YL4eZLkw9Xm097ybk=";
   };
 
-  vendorHash = "sha256-lvFV+bBRTaN8YOhlHdFW+1x8aIIczrfk1ODbT0dXcWs=";
+  vendorHash = "sha256-tLU6fGBX+7L3nAot0PTT9GkCIfCW4+zgye7YMatlhNA=";
 
   subPackages = [ "." ];
 
