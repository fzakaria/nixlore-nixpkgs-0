From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jack-client: 0.5.5 -> 0.5.7
Date: Wed, 14 Oct 2026 12:39:34 +0000
Message-ID: <573997.patch.31421ff66716@nixpkgs.nixlore.dev>
In-Reply-To: <573997@nixpkgs.nixlore.dev>
References: <573997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573997/commits/31421ff6671679bb0b88b454290d95b7b48c1933
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jack-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
index 06a6b18b2812..4132e9b89b18 100644
--- a/pkgs/development/python-modules/jack-client/default.nix
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "jack-client";
-  version = "0.5.5";
+  version = "0.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spatialaudio";
     repo = "jackclient-python";
     tag = finalAttrs.version;
-    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
+    hash = "sha256-zAeLNfQ71g/XTVmh2zwWjJ9nW+b7iVllj/BBi+q1df4=";
   };
 
   patches = [
