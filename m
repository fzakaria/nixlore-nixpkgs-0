From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ha-mcp: 8.4.0 -> 8.4.3
Date: Fri, 11 Sep 2026 04:13:02 +0000
Message-ID: <562129.patch.22f1174d310d@nixpkgs.nixlore.dev>
In-Reply-To: <562129@nixpkgs.nixlore.dev>
References: <562129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562129/commits/22f1174d310d10c0ecb1a9d7e00159be64646c1e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index c59d5c42ef31..da75c0ebfa23 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "8.4.0";
+  version = "8.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "homeassistant-ai";
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S3PdQMG3tz4UDKuteiWXxU4Ord+efGNzQ4DRAWeOZ3U=";
+    hash = "sha256-VrgMLYi8ZBoAflEqM37pP0V8/ud0/OF3bK6OVPWSrbE=";
   };
 
   build-system = [
