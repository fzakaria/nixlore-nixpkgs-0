From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fabric: use __structuredAttrs = true
Date: Mon, 29 Jun 2026 14:43:48 +0000
Message-ID: <536689.patch.c668b28d2173@nixpkgs.nixlore.dev>
In-Reply-To: <536689@nixpkgs.nixlore.dev>
References: <536689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536689/commits/c668b28d217334cf68ebf274f647652ff480e410
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index b2f7013432be..33330393af63 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
   pname = "fabric";
   version = "3.2.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fabric";
