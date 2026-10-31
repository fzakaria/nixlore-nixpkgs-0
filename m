From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleeting-plugin-aws: 1.3.0 -> 1.3.1
Date: Sat, 31 Oct 2026 08:48:26 +0000
Message-ID: <581310.patch.ba80637acbf0@nixpkgs.nixlore.dev>
In-Reply-To: <581310@nixpkgs.nixlore.dev>
References: <581310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581310/commits/ba80637acbf092abf9f28effa5bfabcc7b12bf41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleeting-plugin-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
index c71e713bf084..3729bfe8dba9 100644
--- a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
+++ b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fleeting-plugin-aws";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitLab {
     owner = "gitlab-org/fleeting/plugins";
     repo = "aws";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LgE31SrwPCWBjeKZhqIqDoNzvtnVMCP4u8Jb4emiIBg=";
+    hash = "sha256-RrnABdWaySfWy+jpkGnJRsw30+Zq5i1+0LMtSCcod6s=";
   };
 
-  vendorHash = "sha256-ZEmJR38S2LKeBFogQ4nupupbYBPlWUhdACbLu36R4lY=";
+  vendorHash = "sha256-3o/ycxNkV6gHzEOfS4fl8rYcWHBzG7dJfPZCEOoSiiM=";
 
   # Needed for "fleeting-plugin-aws -version" to not show "dev".
   #
