From: "glmlm" <91877885+glmlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openshell: 0.0.116 -> 0.1.7
Date: Fri, 02 Oct 2026 07:43:17 +0000
Message-ID: <569334.patch.6527985b4d20@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334/commits/6527985b4d20526262733505d26dabfaffda2b46
X-GitHub-Login: glmlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/OpenShell/compare/v0.0.116...v0.1.7

Release notes: https://github.com/NVIDIA/OpenShell/releases/tag/v0.1.7
---
 pkgs/by-name/op/openshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 4a2a89ebd283..af1fe579f78f 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openshell";
-  version = "0.0.116";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "OpenShell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
+    hash = "sha256-mBciX4fPWUtaszWhV8gCpYjQmuAJxKxkhwT6oVKq6jY=";
   };
 
-  cargoHash = "sha256-WVoB7tf1ZxjCo/4sRvKRy8yA0M+R+EjZVkbxr3LHGwQ=";
+  cargoHash = "sha256-4v3SuKRrEi97s4B1IDb0OCwo07/Ld4eKjgwYlXzYT+M=";
 
   nativeBuildInputs = [
     pkg-config
