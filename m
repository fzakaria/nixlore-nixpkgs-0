From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.2 -> 0.1.3
Date: Sun, 22 Nov 2026 04:47:24 +0000
Message-ID: <591591.patch.00b4751c0dae@nixpkgs.nixlore.dev>
In-Reply-To: <591591@nixpkgs.nixlore.dev>
References: <591591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591591/commits/00b4751c0daeb9a5e6438e14e42c30c05e868f2b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.3
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index cc875a078f85..6a5a818d9f15 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UH9iuQUCUB6Y1N/p2/c+71PftgWgd/nJNypLkaxnhsg=";
+    hash = "sha256-NcUV63x+rzzhsryIPBUfHNcJiSADCuNC9K0ANV+UxXs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-/cAzZFcv9pp3fC9vUZVqK2TMuCwzFWX1QxdqtTo3Yo8=";
+    hash = "sha256-eFFNd/jJ8l4a6sxisiunGZp+6wLh8VhPT31jO0btgts=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.42";
+    version = "0.0.43";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-FAdE3QH1WXAIQpt/yQ+d4lxxpNJdqemDqBcOcv5y3JA=";
+      hash = "sha256-T5ZrxjD1A8gbUMReIzKgobH1ZtiXOK6ytBMILWuvduo=";
     };
     build-system = [ hatchling ];
   });
