From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nb: 7.25.5 -> 7.25.6
Date: Mon, 09 Nov 2026 22:02:49 +0000
Message-ID: <585730.patch.bc8b5ca83659@nixpkgs.nixlore.dev>
In-Reply-To: <585730@nixpkgs.nixlore.dev>
References: <585730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585730/commits/bc8b5ca83659c4cbc307b01613b4ff696962d612
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
index 0d52014e17e7..ee00ba5244a8 100644
--- a/pkgs/by-name/nb/nb/package.nix
+++ b/pkgs/by-name/nb/nb/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nb";
-  version = "7.25.5";
+  version = "7.25.6";
 
   src = fetchFromGitHub {
     owner = "xwmx";
     repo = "nb";
     tag = finalAttrs.version;
-    hash = "sha256-T0+jQZCELnVJbHpN8Y59iThiYboNl/PJMXYgoaDlZIg=";
+    hash = "sha256-tKvY42ixJophXoldgkp2OtbGwUUhPo1+0pEe7wZr75Y=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
