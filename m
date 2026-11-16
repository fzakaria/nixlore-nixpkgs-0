From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-data: 1.5.27 -> 1.5.29
Date: Mon, 16 Nov 2026 21:08:43 +0000
Message-ID: <589173.patch.9f94551ca067@nixpkgs.nixlore.dev>
In-Reply-To: <589173@nixpkgs.nixlore.dev>
References: <589173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589173/commits/9f94551ca0679768453bdbc446663f45ea4542cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-data/default.nix b/pkgs/development/python-modules/oelint-data/default.nix
index 7b57e56c2154..8939904a5ae4 100644
--- a/pkgs/development/python-modules/oelint-data/default.nix
+++ b/pkgs/development/python-modules/oelint-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-data";
-  version = "1.5.27";
+  version = "1.5.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-data";
     tag = finalAttrs.version;
-    hash = "sha256-oxvCXsfe3GU7uvlUSQfhIms94uLvNwSBdKPVrm85qo0=";
+    hash = "sha256-6mBaPMoejzqSxhWzX5CtBP4veKwOmGVI5RCPRd0ddQA=";
   };
 
   build-system = [
