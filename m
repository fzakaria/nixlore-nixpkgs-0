From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] gridix: 3.0.0 -> 3.2.0
Date: Sat, 28 Mar 2026 00:28:37 +0000
Message-ID: <504260.patch.536eeb838f54@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/536eeb838f54079596a3c2b5598f47636b5842f3
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 805bf218d12c..60b9575c8278 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.0.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wi1XALHo8B8GZyaHDGht3cg9afxojfNbXYoDrr0Yh8k=";
+    hash = "sha256-1xh+htOC4GG9gR9Fg903ZjNeSXeGFyU1L2RPUlWo+E4=";
   };
 
   cargoHash = "sha256-x7yaHKalDX7UQk2P62F2jHMXeL3oBh/5QgCOb/tzZCw=";
