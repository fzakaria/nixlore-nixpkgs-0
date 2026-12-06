From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] t3code: expose runtimePackages in passthru
Date: Sun, 06 Dec 2026 04:59:43 +0000
Message-ID: <598204.patch.579ad33c8795@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204/commits/579ad33c87959e522d6ebddc51771f7f1ef4b2bc
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from #597431.

Assisted-by: T3 Code (opencode-go/muse-spark-1.3-contributor)
Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 pkgs/by-name/t3/t3code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 5e798b615ed5..c625bdf9c022 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -104,6 +104,7 @@ symlinkJoin {
   '';
 
   passthru = {
+    inherit runtimePackages;
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
