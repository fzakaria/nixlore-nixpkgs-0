From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teleport_18: 18.3.2 -> 18.6.1
Date: Mon, 29 Dec 2025 12:24:15 +0000
Message-ID: <475023.patch.9ec24ad5d76d@nixpkgs.nixlore.dev>
In-Reply-To: <475023@nixpkgs.nixlore.dev>
References: <475023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475023/commits/9ec24ad5d76d5834ab16f0cc5c142e5b1f8f7f90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: https://github.com/gravitational/teleport/releases/tag/v18.4.0 https://github.com/gravitational/teleport/releases/tag/v18.4.1 https://github.com/gravitational/teleport/releases/tag/v18.4.2 https://github.com/gravitational/teleport/releases/tag/v18.5.0 https://github.com/gravitational/teleport/releases/tag/v18.6.0 https://github.com/gravitational/teleport/releases/tag/v18.6.1
Diff: https://github.com/gravitational/teleport/compare/v18.3.2...v18.6.1
(cherry picked from commit 9c2247c10ebf06108046ab3e587debec5f3a9586)
---
 pkgs/by-name/te/teleport_18/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
index ba1ce777de3c..e778fbda34df 100644
--- a/pkgs/by-name/te/teleport_18/package.nix
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -7,10 +7,10 @@
 }:
 
 buildTeleport {
-  version = "18.3.2";
-  hash = "sha256-BeYn/uq81t9aL3xfxc7TJlNhvqJ2MDzN2Cue2XeG7g8=";
-  vendorHash = "sha256-FSG/54vVFVWiJmlUYqS+3l2EoqxM9tUH91/Nap1p8nk=";
-  pnpmHash = "sha256-6sThtwACNEdV0fleaQf3iMmFxPsd0AshYeYZUatFMcg=";
+  version = "18.6.1";
+  hash = "sha256-Jtjy2qmlm7zsl0a8o4/4jWdnse1yFR++oq3FcDuQOJo=";
+  vendorHash = "sha256-PW8UP1YuUssw//1qb3oUN/FrbLUwt6D+c4q6jrm09Xk=";
+  pnpmHash = "sha256-xjAqyReWRdty67LWaNX1jG4/uCeQtUMH/BKLIHUx6+0=";
   cargoHash = "sha256-ia4We4IfIkqz82aFMVvXdzjDXw0w+OJSPVdutfau6PA=";
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_99;
