From: "sheeki003" <36009418+sheeki03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: 0.4.1 -> 0.4.2
Date: Fri, 11 Sep 2026 15:47:15 +0000
Message-ID: <562326.patch.b579bfdf7d16@nixpkgs.nixlore.dev>
In-Reply-To: <562326@nixpkgs.nixlore.dev>
References: <562326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562326/commits/b579bfdf7d16c7384e9c2ad34e8e646f802b5ca7
X-GitHub-Login: sheeki03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sheeki03/tirith/compare/v0.4.1...v0.4.2

Changelog: https://github.com/sheeki03/tirith/blob/v0.4.1/CHANGELOG.md
---
 pkgs/by-name/ti/tirith/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 58b7605a0d21..8286fc51594a 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -8,15 +8,15 @@
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "tirith";
-  version = "0.4.1";
+  version = "0.4.2";
   src = fetchFromGitHub {
     owner = "sheeki03";
     repo = "tirith";
     tag = "v${final.version}";
-    hash = "sha256-WyLcLKQ75UVaE6WtT0CaxfDS4qY/ShO9roMxQJPp5qE=";
+    hash = "sha256-5feylgprI/k+Y3dNeEdl3/TpNBdvjRA6u8RjD4eMQP4=";
   };
 
-  cargoHash = "sha256-MYYAltyAFFt1BSkOwWpMEKw5rzQfduzDG7JcBEzKbOg=";
+  cargoHash = "sha256-J58LW86QbSU4us6MCq8I0Oh8+uSHsSigEQwsXVNu4LU=";
 
   cargoBuildFlags = [
     "-p"
