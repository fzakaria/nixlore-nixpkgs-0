From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oterm: 0.26.0 -> 0.26.1
Date: Mon, 16 Nov 2026 22:37:06 +0000
Message-ID: <589211.patch.4b94cf5251ed@nixpkgs.nixlore.dev>
In-Reply-To: <589211@nixpkgs.nixlore.dev>
References: <589211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589211/commits/4b94cf5251edaf46e3e67bb933dcc3aae230bfb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index cb952b644710..6559ca5c4560 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -18,14 +18,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "oterm";
-  version = "0.26.0";
+  version = "0.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggozad";
     repo = "oterm";
     tag = finalAttrs.version;
-    hash = "sha256-WlUgwOpXX4/AkCzWY+NYMSNVIXZyfpOEaXKYuXpBSJg=";
+    hash = "sha256-ZabbEkTAMrF0EoRuRRdpfB/BX0r0H7jyauoQW4TNXdc=";
   };
 
   pythonRelaxDeps = true;
