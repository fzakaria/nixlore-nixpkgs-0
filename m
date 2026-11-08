From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/59] python3Packages.angr: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:24 +0000
Message-ID: <584769.patch.7a911b560438@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/7a911b560438fc3c35cdae2f028fbfad5f9d2391
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/angr/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 3caa939efabd..620eec6fcd55 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -158,7 +158,6 @@ buildPythonPackage (finalAttrs: {
   passthru.tests.smoke =
     runCommandCC "angr-smoke-test"
       {
-        __structuredAttrs = true;
         nativeBuildInputs = [
           (python.withPackages (_: [
             finalAttrs.finalPackage
