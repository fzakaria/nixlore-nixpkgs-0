From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauno-monitor: 0.3.9 -> 0.3.10
Date: Mon, 16 Nov 2026 20:50:20 +0000
Message-ID: <589168.patch.1828e0789977@nixpkgs.nixlore.dev>
In-Reply-To: <589168@nixpkgs.nixlore.dev>
References: <589168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589168/commits/1828e0789977e3a654999532b8df4c66478638f0
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauno-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
index 3c9311e93bb0..30c94c2d468d 100644
--- a/pkgs/by-name/ta/tauno-monitor/package.nix
+++ b/pkgs/by-name/ta/tauno-monitor/package.nix
@@ -14,14 +14,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tauno-monitor";
-  version = "0.3.9";
+  version = "0.3.10";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "taunoe";
     repo = "tauno-monitor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fpcY37XAN24IllXe+TuuE1xCtwlq8709D8jTtF39T0o=";
+    hash = "sha256-rs/Q5Bgyqhx0NRLTpIDQKWr8nD/wsKOIrFrMjil+ctc=";
   };
 
   nativeBuildInputs = [
