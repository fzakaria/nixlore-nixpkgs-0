From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.tmodbus: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:54 +0000
Message-ID: <572961.patch.8620d64c06c4@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/8620d64c06c4095951959523c1b4626f96922e87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tmodbus/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
index 39252874b342..af374b7a8148 100644
--- a/pkgs/development/python-modules/tmodbus/default.nix
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -64,8 +64,6 @@ buildPythonPackage (finalAttrs: {
   inherit version src;
   pyproject = true;
 
-  __structuredAttrs = true;
-
   postPatch = ''
     substituteInPlace integration_tests/helpers.py \
       --replace-fail "/usr/bin/socat" "${lib.getExe socat}"
