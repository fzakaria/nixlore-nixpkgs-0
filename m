From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ha-mcp: 6.6.1 -> 6.6.1.dev206
Date: Sat, 14 Feb 2026 12:39:45 +0000
Message-ID: <490377.patch.9586a4c966c8@nixpkgs.nixlore.dev>
In-Reply-To: <490377@nixpkgs.nixlore.dev>
References: <490377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490377/commits/9586a4c966c88d9709be764242e6fdd80e8aa543
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-mcp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
index c7a62aee4860..869bc4d4d9c4 100644
--- a/pkgs/by-name/ha/ha-mcp/package.nix
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ha-mcp";
-  version = "6.6.1";
+  version = "6.6.1.dev206";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "homeassistant-ai";
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yAJbvfIH5ewRTip8whbOKxE479qAihESaiLFTnhpRkY=";
+    hash = "sha256-M+jW/uv+hgueiEpi1zO4RSSi3kyQK4X9M/HOBo56S9c=";
   };
 
   build-system = with python3Packages; [
