From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.102.1 -> 2.103.0
Date: Fri, 23 Oct 2026 02:08:43 +0000
Message-ID: <577624.patch.e15a6b575061@nixpkgs.nixlore.dev>
In-Reply-To: <577624@nixpkgs.nixlore.dev>
References: <577624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577624/commits/e15a6b575061dd05e6cbd5673377fda849c83967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.102.1...v2.103.0

Changelog: https://github.com/cli/cli/releases/tag/v2.103.0
(cherry picked from commit 0ee37cec01d64f508e1bd3b1e035bbe663dbe62c)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 630da2420516..091aceb1b8cd 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.102.1";
+  version = "2.103.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yc63APqTd5a/caRoU1qmNm5zv1eYlJ1QW/s28+OIfPI=";
+    hash = "sha256-unaFckDrXrSV/75/eUAUG4ZxMt+SgcY7GRgVwdNHARg=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-l49T5ZXrXmeFcwT4lWeK4i3/pXv/Y7Btqd1Wwb+lJT8=";
+  vendorHash = "sha256-o4p/SBVzlj+Qf3XNt5UzAbQUFrJHHOEjTCCE03+kvJs=";
 
   nativeBuildInputs = [
     installShellFiles
