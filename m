From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] gridix: update to 3.7.1
Date: Sat, 28 Mar 2026 00:28:44 +0000
Message-ID: <504260.patch.f26a58d964c7@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/f26a58d964c7795407769dd2696b18a09dc25539
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 3aa0e505bf74..35356da28ebe 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.7.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-daXSv++JtzbetDAcZ+u1fYlmNrTCBmkEyf9lZ5Bgbw4=";
+    hash = "sha256-I0I6OgSS9iviM77ddHRdVAwRk6Mhl4qZyeAj/gnCvT4=";
   };
 
-  cargoHash = "sha256-58uLzSFkBGVch9oIAfnpAvOxdDs7Q5rXijqmHMHN+8M=";
+  cargoHash = "sha256-XgF0gRJWvFg4obaBNBXc117q7pf5hWDZ3T6T46gRB+Y=";
 
   nativeBuildInputs = [
     pkg-config
