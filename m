From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reolink: fix version
Date: Sat, 19 Sep 2026 20:07:54 +0000
Message-ID: <565035.patch.53bc0fe39708@nixpkgs.nixlore.dev>
In-Reply-To: <565035@nixpkgs.nixlore.dev>
References: <565035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565035/commits/53bc0fe39708090b3c426962b9ce0f3a4245f107
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mismatch between source and meta data
---
 pkgs/development/python-modules/reolink/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reolink/default.nix b/pkgs/development/python-modules/reolink/default.nix
index d67d0c7c1120..bfe3f984c84e 100644
--- a/pkgs/development/python-modules/reolink/default.nix
+++ b/pkgs/development/python-modules/reolink/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "reolink";
-  version = "0.64";
+  version = "0.0.64";
   pyproject = true;
 
   src = fetchFromGitHub {
