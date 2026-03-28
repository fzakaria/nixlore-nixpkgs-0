From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] gridix: 3.2.0 -> 3.2.1
Date: Sat, 28 Mar 2026 00:28:38 +0000
Message-ID: <504260.patch.372df2df09ff@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/372df2df09ff6b0ba50251c32d12beec908dbf3f
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 60b9575c8278..da0591a5c8e2 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1xh+htOC4GG9gR9Fg903ZjNeSXeGFyU1L2RPUlWo+E4=";
+    hash = "sha256-OCwfDmJqjC2WVhYBdOwAIHH8sVLqhgcHJP5UIRHSv/Q=";
   };
 
-  cargoHash = "sha256-x7yaHKalDX7UQk2P62F2jHMXeL3oBh/5QgCOb/tzZCw=";
+  cargoHash = "sha256-qpHFBr0OQGPOEk9PR40Xb8tqoW7fqwtMvfIfQt+6fJo=";
 
   nativeBuildInputs = [
     pkg-config
