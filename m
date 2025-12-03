From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.holidays: 0.85 -> 0.86
Date: Wed, 03 Dec 2025 11:33:21 +0000
Message-ID: <467455.patch.52b9b79b2882@nixpkgs.nixlore.dev>
In-Reply-To: <467455@nixpkgs.nixlore.dev>
References: <467455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467455/commits/52b9b79b2882c2c5f786af67a2710d029ca3158d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vacanza/python-holidays/compare/v0.85...v0.86

Changelog: https://github.com/vacanza/holidays/blob/v0.86/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 647859ca8621..591996507714 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.85";
+  version = "0.86";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${version}";
-    hash = "sha256-ExleK66foB2Q/KK7zcPJ16q4ucz3gOkntB2SQETfHqk=";
+    hash = "sha256-nQfUSjYhcJMezR6TPpLUhWuHVTMDSMmA2+ZFssV+ggI=";
   };
 
   build-system = [
