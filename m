From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.napalm-hp-procurve: fix build; wrong pname
Date: Thu, 06 Aug 2026 20:40:43 +0000
Message-ID: <549982.patch.2a3902873874@nixpkgs.nixlore.dev>
In-Reply-To: <549982@nixpkgs.nixlore.dev>
References: <549982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549982/commits/2a3902873874f8fcd44dd0ba2ff9f38c22dad43c
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napalm/hp-procurve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/napalm/hp-procurve.nix b/pkgs/development/python-modules/napalm/hp-procurve.nix
index ef6ec5862bc9..d346a5a5b4ae 100644
--- a/pkgs/development/python-modules/napalm/hp-procurve.nix
+++ b/pkgs/development/python-modules/napalm/hp-procurve.nix
@@ -12,7 +12,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "napalm-hp-procurve";
+  pname = "napalm-procurve";
   version = "0.7.0";
   pyproject = true;
 
