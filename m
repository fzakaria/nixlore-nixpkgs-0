From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] python3Packages.oslo-log: 8.3.0 -> 8.3.2
Date: Fri, 30 Oct 2026 11:21:24 +0000
Message-ID: <580938.patch.2a19a5e032ec@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/2a19a5e032ec4a91bbf6df0bac5487acf3bf0632
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/oslo.log/compare/8.3.0...8.3.2
---
 pkgs/development/python-modules/oslo-log/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index 9c02b3186e1c..c6630acf3438 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oslo-log";
-  version = "8.3.0";
+  version = "8.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.log";
     tag = finalAttrs.version;
-    hash = "sha256-teESuCQg8fxCWPMUWTTYyBIGSn9m916Uoy3UkWArVVs=";
+    hash = "sha256-b57pX/+wFZV0vtMKqIUtVZBmlhTd5rZaqV8NSv9vfaQ=";
   };
 
   # Manually set version because prb wants to get it from the git upstream repository (and we are
