From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfripper: 1.22.0 -> 1.22.1
Date: Tue, 27 Oct 2026 19:38:16 +0000
Message-ID: <579763.patch.d919a6c62e1b@nixpkgs.nixlore.dev>
In-Reply-To: <579763@nixpkgs.nixlore.dev>
References: <579763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579763/commits/d919a6c62e1b29a63adbcc217a1fd05cbcf77e47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/cfripper/compare/v1.22.0...v1.22.1

Changelog: https://github.com/Skyscanner/cfripper/releases/tag/v1.22.1
---
 pkgs/by-name/cf/cfripper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfripper/package.nix b/pkgs/by-name/cf/cfripper/package.nix
index 787d9369b497..8cc73d53fe61 100644
--- a/pkgs/by-name/cf/cfripper/package.nix
+++ b/pkgs/by-name/cf/cfripper/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cfripper";
-  version = "1.22.0";
+  version = "1.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "cfripper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mLV2WYMEJkoZ9dECcZUuAqiqj7OQqA/l9LczPF+ZAys=";
+    hash = "sha256-8foAxflt8+p+UF7puyHxOuP3yyIVTTVJdfICadpMhmY=";
   };
 
   pythonRelaxDeps = [
