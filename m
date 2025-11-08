From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wayfire.wf-shell: add man output
Date: Sat, 08 Nov 2025 22:27:46 +0000
Message-ID: <459885.patch.74da087fa89b@nixpkgs.nixlore.dev>
In-Reply-To: <459885@nixpkgs.nixlore.dev>
References: <459885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459885/commits/74da087fa89bf9eb646875042dd50815ef364a2d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/wayfire/wf-shell.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
index 2405290947e5..0ad7e8efea7e 100644
--- a/pkgs/applications/window-managers/wayfire/wf-shell.nix
+++ b/pkgs/applications/window-managers/wayfire/wf-shell.nix
@@ -17,6 +17,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "wf-shell";
   version = "0.10.0";
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
