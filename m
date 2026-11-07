From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tft-cli: 0.0.38 -> 0.0.40
Date: Sat, 07 Nov 2026 06:39:33 +0000
Message-ID: <584307.patch.9eb82e6995f2@nixpkgs.nixlore.dev>
In-Reply-To: <584307@nixpkgs.nixlore.dev>
References: <584307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584307/commits/9eb82e6995f2fa008115189af8415adb5d1e56e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tft-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
index d821a0357625..83e2214536d7 100644
--- a/pkgs/by-name/tf/tft-cli/package.nix
+++ b/pkgs/by-name/tf/tft-cli/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tft-cli";
-  version = "0.0.38";
+  version = "0.0.40";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "testing-farm";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-guoZfFkx9VNXiJy61Cg08G/H4HIcSZ66J+US69SsioM=";
+    hash = "sha256-8oHy0oSwHHhQ3hitmz06/gEUY3L2K8fUuLUVxcy+Q2Y=";
   };
 
   build-system = with python3Packages; [
