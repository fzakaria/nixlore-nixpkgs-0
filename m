From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes: fix tests not being collected
Date: Wed, 25 Nov 2026 12:05:10 +0000
Message-ID: <593022.patch.d4bad449c374@nixpkgs.nixlore.dev>
In-Reply-To: <593022@nixpkgs.nixlore.dev>
References: <593022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593022/commits/d4bad449c374d9b8321d62e523a3040e6870f5e9
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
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
 
