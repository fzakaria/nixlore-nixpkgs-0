From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] zenoh: 1.10.0 -> 1.10.1
Date: Wed, 07 Oct 2026 14:45:13 +0000
Message-ID: <571348.patch.677c8739b861@nixpkgs.nixlore.dev>
In-Reply-To: <571348@nixpkgs.nixlore.dev>
References: <571348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571348/commits/677c8739b8614bdcb35b48d26e31ecdc2e8d03a5
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index 360df93cc28d..e0a2d8762425 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh";
-  version = "1.10.0"; # nixpkgs-update: no auto update
+  version = "1.10.1"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh";
     rev = finalAttrs.version;
-    hash = "sha256-5cRS9N4MgVkCaydN1FBgzOXRhwyUESnk6UwIfsEnHXE=";
+    hash = "sha256-RF/1xvJxx8D4LQWJOUZuxYvWRIpFdGS0BWJAhsiDXho=";
   };
 
-  cargoHash = "sha256-qsULjxLwXcrJQbH2qf9rOhterde8G73hYlBbCQQUUYc=";
+  cargoHash = "sha256-cfOKHfunZa/mTj9CuGiJ6DCnp6C1Cu3Bre+HSkz1Qo4=";
 
   cargoBuildFlags = [
     "--workspace"
