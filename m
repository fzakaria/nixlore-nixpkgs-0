From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zilf: 1.8 -> 1.10
Date: Sun, 15 Nov 2026 11:24:16 +0000
Message-ID: <588553.patch.27c1b1043738@nixpkgs.nixlore.dev>
In-Reply-To: <588553@nixpkgs.nixlore.dev>
References: <588553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588553/commits/27c1b104373808cfcdaaa304686fa53cc4eec8fe
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/zi/zilf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zilf/package.nix b/pkgs/by-name/zi/zilf/package.nix
index a117709b8517..2e1f216eb9ad 100644
--- a/pkgs/by-name/zi/zilf/package.nix
+++ b/pkgs/by-name/zi/zilf/package.nix
@@ -7,14 +7,14 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "zilf";
-  version = "1.8";
+  version = "1.10";
 
   src = fetchFromGitLab {
     domain = "foss.heptapod.net";
     owner = "zilf";
     repo = "zilf";
     tag = finalAttrs.version;
-    hash = "sha256-SO8neu893ruZJcdbg/97mVFI5EGvz6dhKKX6gzIUJ0A=";
+    hash = "sha256-5yPcIiC5QYMeqB4Jb1Fc13KgFekd9xcI5Oze7u1H3d4=";
   };
 
   postPatch = ''
