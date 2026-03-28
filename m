From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] gridix: init at 3.7.0
Date: Sat, 28 Mar 2026 00:28:43 +0000
Message-ID: <504260.patch.4b14b107867e@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/4b14b107867ea89689e4028a62a6a6daa04ef43d
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 343767d2f955..3aa0e505bf74 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iz28bP/ZqrDbtNbCjfDpB/SU/KTeaoN63rtELs7QOlI=";
+    hash = "sha256-daXSv++JtzbetDAcZ+u1fYlmNrTCBmkEyf9lZ5Bgbw4=";
   };
 
-  cargoHash = "sha256-rfbk9U9rXCqpW7L+uQnHM3i7VyAKAjbmMvhE+twE6zI=";
+  cargoHash = "sha256-58uLzSFkBGVch9oIAfnpAvOxdDs7Q5rXijqmHMHN+8M=";
 
   nativeBuildInputs = [
     pkg-config
