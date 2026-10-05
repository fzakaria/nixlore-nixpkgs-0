From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywiim: 2.3.7 -> 2.3.9
Date: Mon, 05 Oct 2026 12:46:48 +0000
Message-ID: <570503.patch.914303e8ada7@nixpkgs.nixlore.dev>
In-Reply-To: <570503@nixpkgs.nixlore.dev>
References: <570503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570503/commits/914303e8ada75d3f76d89d8a73a5b188878c7078
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
index feeebe007f26..82cda0ab465b 100644
--- a/pkgs/development/python-modules/pywiim/default.nix
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -23,14 +23,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pywiim";
-  version = "2.3.7";
+  version = "2.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjcumming";
     repo = "pywiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ORAC/94C8Q/ASr8qZmRQg2tlc46G4nLJg9+EHgJwGQ0=";
+    hash = "sha256-q7kVJjt7e1PCTdlzjhp+c6lUujEQCaOnzK18G3pOWr8=";
   };
 
   build-system = [
