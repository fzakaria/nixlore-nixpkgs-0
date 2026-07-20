From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox_4_5: 4.5.9 -> 4.5.10
Date: Mon, 20 Jul 2026 17:35:31 +0000
Message-ID: <543916.patch.76709bbb1a83@nixpkgs.nixlore.dev>
In-Reply-To: <543916@nixpkgs.nixlore.dev>
References: <543916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543916/commits/76709bbb1a8301510965fa6334afd16e774dd9dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/netbox-community/netbox/blob/v4.5.10/docs/release-notes/version-4.5.md
(cherry picked from commit ebd3737c75a641f065b0c6bd73a9ba9914a25725)
---
 pkgs/by-name/ne/netbox_4_5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index 879603c19e6a..d243fe3e32df 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -17,14 +17,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.5.9";
+  version = "4.5.10";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-S8/2ZLYhYKBEpz3EGTyQPAPexX4se3MnmaH5aStVEj0=";
+    hash = "sha256-ilhjRWoV2Z1e1sAiRT9PEGhhnznkKRp5RnV3lUdnBRQ=";
   };
 
   patches = [
