From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliphist: add bash to buildInputs
Date: Sun, 16 Nov 2025 15:29:34 +0000
Message-ID: <462268.patch.3cb4ed8aa934@nixpkgs.nixlore.dev>
In-Reply-To: <462268@nixpkgs.nixlore.dev>
References: <462268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462268/commits/3cb4ed8aa93436f3edff71fa03702928f43f30de
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliphist/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
index 5fa6d02cb331..4aede5af1156 100644
--- a/pkgs/by-name/cl/cliphist/package.nix
+++ b/pkgs/by-name/cl/cliphist/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bash,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -26,6 +27,8 @@ buildGoModule rec {
     updateScript = nix-update-script { };
   };
 
+  buildInputs = [ bash ];
+
   meta = with lib; {
     description = "Wayland clipboard manager";
     homepage = "https://github.com/sentriz/cliphist";
