From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox_4_3: 4.3.5 -> 4.3.7
Date: Thu, 28 Aug 2025 16:23:07 +0000
Message-ID: <437967.patch.e59a7777050d@nixpkgs.nixlore.dev>
In-Reply-To: <437967@nixpkgs.nixlore.dev>
References: <437967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437967/commits/e59a7777050d9ba74044d482b06f30c1d89575f6
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  - https://github.com/netbox-community/netbox/releases/tag/v4.3.7
  - https://github.com/netbox-community/netbox/releases/tag/v4.3.6
Full changelog: https://github.com/netbox-community/netbox/compare/v4.3.5...v4.3.7
---
 pkgs/by-name/ne/netbox_4_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_3/package.nix b/pkgs/by-name/ne/netbox_4_3/package.nix
index db6fc25b88e1..81af0510f3ae 100644
--- a/pkgs/by-name/ne/netbox_4_3/package.nix
+++ b/pkgs/by-name/ne/netbox_4_3/package.nix
@@ -16,14 +16,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.3.5";
+  version = "4.3.7";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-EbbYHtdXcyg12FVuSBx4CAOD0TZ8PHBDQ4nv2mzTZIw=";
+    hash = "sha256-xVOP1D3C12M0M8oTrCA0M17NLuor+46UwiaKymSAVJM=";
   };
 
   patches = [
