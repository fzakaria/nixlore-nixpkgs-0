From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauno-monitor: 0.3.8 -> 0.3.9
Date: Wed, 21 Oct 2026 20:51:59 +0000
Message-ID: <577011.patch.fdd4d282f0c1@nixpkgs.nixlore.dev>
In-Reply-To: <577011@nixpkgs.nixlore.dev>
References: <577011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577011/commits/fdd4d282f0c1938dbb19659fe14cf5b96483d1c8
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauno-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
index 1e4ee28982a5..4bcf3b71e299 100644
--- a/pkgs/by-name/ta/tauno-monitor/package.nix
+++ b/pkgs/by-name/ta/tauno-monitor/package.nix
@@ -14,7 +14,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tauno-monitor";
-  version = "0.3.8";
+  version = "0.3.9";
   pyproject = false;
 
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "taunoe";
     repo = "tauno-monitor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pvZ9ovaoiG6ei+/eXXl7qt2lzPDmCjz3c+tTT1USogw=";
+    hash = "sha256-fpcY37XAN24IllXe+TuuE1xCtwlq8709D8jTtF39T0o=";
   };
 
   nativeBuildInputs = [
