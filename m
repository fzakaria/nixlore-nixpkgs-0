From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gridix: init at 2.0.2
Date: Fri, 19 Dec 2025 19:25:03 +0000
Message-ID: <472483.patch.1a3daead08e1@nixpkgs.nixlore.dev>
In-Reply-To: <472483@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483/commits/1a3daead08e1d1cba521eead060e8cacdba602cc
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 503e5eb5449d..a49e46ce4411 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RVOD6PdneFjA/CXsWyRpbx7/oICKXYov5Dm0aimdCTY=";
+    hash = "sha256-lW32q+zpcSSd+dJduTqzYqtdyz1HnaK/BjwhhruWY/E=";
   };
 
-  cargoHash = "sha256-VFgLpZHHqcH2mwhoPlBtgNX/5SahLcBXQUWGWnN2Xhs=";
+  cargoHash = "sha256-7MPtDK8Ghp5C+11S2EpWSJFewQHfYF8ijILgI5GS1K0=";
 
   nativeBuildInputs = [
     pkg-config
