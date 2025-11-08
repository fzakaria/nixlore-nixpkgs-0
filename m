From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] wayfire: add man output
Date: Sat, 08 Nov 2025 22:27:45 +0000
Message-ID: <459885.patch.c241c7eb266d@nixpkgs.nixlore.dev>
In-Reply-To: <459885@nixpkgs.nixlore.dev>
References: <459885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459885/commits/c241c7eb266dd4a4d7c2d33e96faa62e62ea9858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/wayfire/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index 49acba82cc61..8ddbb3e0510a 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire";
   version = "0.10.0";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire";
