From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.11.8 -> 1.11.14
Date: Thu, 01 Oct 2026 22:36:25 +0000
Message-ID: <569213.patch.63f893d479d8@nixpkgs.nixlore.dev>
In-Reply-To: <569213@nixpkgs.nixlore.dev>
References: <569213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569213/commits/63f893d479d85399b55e2bb483bdfc3228d6ade0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.11.8...v1.11.14

Changelog: https://github.com/opentofu/opentofu/blob/v1.11.14/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 4a25b64c5c6c..cb11834ec3a5 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,16 +16,16 @@
 let
   package = buildGoModule rec {
     pname = "opentofu";
-    version = "1.11.8";
+    version = "1.11.14";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-0lsx+tLo/m7crkRLOtASwLpbjnpghFrsxuwNr2d+7y0=";
+      hash = "sha256-X7wuLy3ZkcFIx0vTrRjrn+769kYHn1Bkr0iXzckiRXc=";
     };
 
-    vendorHash = "sha256-WO5OtKwluks5nuSHJ4NO1+EKhtCrJE9MuMGmu5fYKM4=";
+    vendorHash = "sha256-wfzriNlm3Ju85BntWuHQ4DP8Cwlrp0elym2pB3PsSA8=";
     ldflags = [
       "-s"
       "-w"
