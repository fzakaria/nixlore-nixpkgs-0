From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crow: 1.3.4 -> 1.3.5
Date: Mon, 02 Nov 2026 05:41:11 +0000
Message-ID: <582096.patch.7bbb1d13b1f8@nixpkgs.nixlore.dev>
In-Reply-To: <582096@nixpkgs.nixlore.dev>
References: <582096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582096/commits/7bbb1d13b1f89308d642aa360a978f789fb4bd51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
index 4ff4213e02c5..3f39589ccba9 100644
--- a/pkgs/by-name/cr/crow/package.nix
+++ b/pkgs/by-name/cr/crow/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crow";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromGitHub {
     owner = "CrowCpp";
     repo = "Crow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XFiRxvVoNjk8TVt8X7Ha1E1O90jzoLRyH4PdTtRAWUg=";
+    hash = "sha256-1tdVvCu2pVDoSXZiVfn3xvCPJYlO5OE64wfr1tl5o2E=";
   };
 
   patches = [
