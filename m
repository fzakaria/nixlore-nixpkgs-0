From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes: fix tests not being collected
Date: Wed, 25 Nov 2026 23:16:08 +0000
Message-ID: <593337.patch.a62277429daf@nixpkgs.nixlore.dev>
In-Reply-To: <593337@nixpkgs.nixlore.dev>
References: <593337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593337/commits/a62277429daf1d480fad7fef473c7c66a5e2a038
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit d4bad449c374d9b8321d62e523a3040e6870f5e9)
---
 pkgs/development/python-modules/qcodes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index 3e5b86d0e0ef..ecdb55f2db16 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -158,7 +158,7 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [
     "-v"
-    "--hypothesis-profile ci"
+    "--hypothesis-profile=ci"
     # Follow upstream with settings
     "--durations=20"
 
