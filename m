From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghz: 0.120.0 -> 0.121.0
Date: Sun, 07 Dec 2025 03:52:42 +0000
Message-ID: <468605.patch.a5f0c9c4162f@nixpkgs.nixlore.dev>
In-Reply-To: <468605@nixpkgs.nixlore.dev>
References: <468605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468605/commits/a5f0c9c4162f4b4abde081174438b0b6a2647646
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghz/package.nix b/pkgs/by-name/gh/ghz/package.nix
index a5d37a552d22..993911fa52ff 100644
--- a/pkgs/by-name/gh/ghz/package.nix
+++ b/pkgs/by-name/gh/ghz/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "ghz";
-  version = "0.120.0";
+  version = "0.121.0";
 
   src = fetchFromGitHub {
     owner = "bojand";
     repo = "ghz";
     rev = "v${version}";
-    sha256 = "sha256-EzyQbMoR4veHbc9VaNfiXMi18wXbTbDPfDxo5NCk7CE=";
+    sha256 = "sha256-hfHhsargP/odmpbfO24aDXr5m9VeDNOYyi1n9ji2trU=";
   };
 
-  vendorHash = "sha256-7TrYWmVKxHKVTyiIak7tRYKE4hgG/4zfsM76bJRxnAk=";
+  vendorHash = "sha256-eu0YPKddYfjbOkF0yrUPu2PsjsyIn2pBm9+CDrRlB2k=";
 
   subPackages = [
     "cmd/ghz"
