From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.euporie: relax timg
Date: Fri, 04 Dec 2026 22:23:00 +0000
Message-ID: <597698.patch.34ec796860c4@nixpkgs.nixlore.dev>
In-Reply-To: <597698@nixpkgs.nixlore.dev>
References: <597698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597698/commits/34ec796860c4c092c7f53170285e79aa6f1f3f5f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 06423b28d2cdd318074e3102fb575375c13e3548)
---
 pkgs/development/python-modules/euporie/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
index 63382991d858..50b1fbedcfa0 100644
--- a/pkgs/development/python-modules/euporie/default.nix
+++ b/pkgs/development/python-modules/euporie/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage (finalAttrs: {
     "markdown-it-py"
     "mdit-py-plugins"
     "platformdirs"
+    "timg"
     "universal-pathlib"
   ];
   dependencies = [
