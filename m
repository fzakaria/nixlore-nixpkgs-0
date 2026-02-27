From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.psd-tools: remove disabled
Date: Fri, 27 Feb 2026 21:46:21 +0000
Message-ID: <494984.patch.fb71481bef7d@nixpkgs.nixlore.dev>
In-Reply-To: <494984@nixpkgs.nixlore.dev>
References: <494984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494984/commits/fb71481bef7db27af50d548059fd91ffa900056c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78983cd3419f8bd8f7b3b75d8974fe1a5f6ece7b)
---
 pkgs/development/python-modules/psd-tools/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index 31fd81deffcc..40cdf546bc36 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   attrs,
   docopt,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "1.12.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "psd-tools";
     repo = "psd-tools";
