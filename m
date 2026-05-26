From: "ElSebas41" <achavezaiquipa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-hyprland: 1.3 -> 2.0.0
Date: Tue, 26 May 2026 02:17:56 +0000
Message-ID: <524279.patch.3cf7876904f4@nixpkgs.nixlore.dev>
In-Reply-To: <524279@nixpkgs.nixlore.dev>
References: <524279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524279/commits/3cf7876904f4a217236e15da78e2ec6c39034bc1
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
index 7739a58a7631..85fecaaf87e8 100644
--- a/pkgs/by-name/ca/catppuccin-hyprland/package.nix
+++ b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "catppuccin-hyprland";
-  version = "1.3";
+  version = "2.0.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "catppuccin";
     repo = "hyprland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jkk021LLjCLpWOaInzO4Klg6UOR4Sh5IcKdUxIn7Dis=";
+    hash = "sha256-jGqBpSQa793phan9PeU2yXMX1nxzYClthQSeTwdqgEQ=";
   };
 
   installPhase = ''
