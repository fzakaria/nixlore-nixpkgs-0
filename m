From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-mcu-link: 0.6.18 -> 0.6.19
Date: Tue, 01 Dec 2026 14:43:52 +0000
Message-ID: <596129.patch.1b4740520644@nixpkgs.nixlore.dev>
In-Reply-To: <596129@nixpkgs.nixlore.dev>
References: <596129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596129/commits/1b4740520644ff8fb68ea06d0adcab6c5f00a451
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-mcu-link/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index 5071871341d7..c58a73f9d531 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spsdk-mcu-link";
-  version = "0.6.18";
+  version = "0.6.19";
   pyproject = true;
 
   # Latest tag missing on GitHub
   src = fetchPypi {
     pname = "spsdk_mcu_link";
     inherit (finalAttrs) version;
-    hash = "sha256-YOJpnh525r08FDXUVNA/GYNLMjjqCs1E852A9lt/gHc=";
+    hash = "sha256-LlOIBURb8ALB6HBBr/smG8yUgEwBgvN/all7ESU/QCg=";
   };
 
   build-system = [
