From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.euporie: relax timg
Date: Fri, 20 Nov 2026 06:39:34 +0000
Message-ID: <590751.patch.06423b28d2cd@nixpkgs.nixlore.dev>
In-Reply-To: <590751@nixpkgs.nixlore.dev>
References: <590751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590751/commits/06423b28d2cdd318074e3102fb575375c13e3548
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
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
