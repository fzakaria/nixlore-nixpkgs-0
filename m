From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bosch-alarm-mode2: 0.4.10 -> 0.4.11
Date: Sat, 10 Oct 2026 11:43:11 +0000
Message-ID: <572460.patch.ef3b80d038b1@nixpkgs.nixlore.dev>
In-Reply-To: <572460@nixpkgs.nixlore.dev>
References: <572460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572460/commits/ef3b80d038b1f47550bc9972560e1939b2bb92cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mag1024/bosch-alarm-mode2/compare/v0.4.10...v0.4.11
---
 pkgs/development/python-modules/bosch-alarm-mode2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
index 51244df2d063..b52f6a0d7be6 100644
--- a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
+++ b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bosch-alarm-mode2";
-  version = "0.4.10";
+  version = "0.4.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mag1024";
     repo = "bosch-alarm-mode2";
     tag = "v${version}";
-    hash = "sha256-XpLMPFi3e6iTtKGfVXN4VbnPyNLVjSFrodyFK+zelF4=";
+    hash = "sha256-xGjEC9/8f+KIK1VPd02kO6y2mcP/1AMIF4vDKY4iwJ0=";
   };
 
   build-system = [
