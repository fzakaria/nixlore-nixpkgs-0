From: "Jan Likar" <jan.likar@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshell: 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 11:27:18 +0000
Message-ID: <558356.patch.2603063ac49f@nixpkgs.nixlore.dev>
In-Reply-To: <558356@nixpkgs.nixlore.dev>
References: <558356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558356/commits/2603063ac49f566a1d17c6fc2e0f5aed1f163d38
X-GitHub-Login: JanLikar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/OpenShell/compare/v0.0.36...v0.0.116
Release notes: https://github.com/NVIDIA/OpenShell/releases/tag/v0.0.116
---
 pkgs/by-name/op/openshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index bc0c1885360f..4a2a89ebd283 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openshell";
-  version = "0.0.36";
+  version = "0.0.116";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "OpenShell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AnZliQrn5kwaVJw1LEorT+VPtIk2NIbVY0QISxfnORs=";
+    hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
   };
 
-  cargoHash = "sha256-kmmzzph39KaAXkEbjOHMoTRltX2ttqxtHppb6apoSSs=";
+  cargoHash = "sha256-WVoB7tf1ZxjCo/4sRvKRy8yA0M+R+EjZVkbxr3LHGwQ=";
 
   nativeBuildInputs = [
     pkg-config
