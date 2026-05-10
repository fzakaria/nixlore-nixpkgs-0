From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: 4.5.9 -> 4.6.2
Date: Sun, 10 May 2026 02:42:13 +0000
Message-ID: <518557.patch.365b038caacf@nixpkgs.nixlore.dev>
In-Reply-To: <518557@nixpkgs.nixlore.dev>
References: <518557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518557/commits/365b038caacf3dc1c0d06f298f4ed2d858cd03ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index 4f8ffa396e77..930b4ba32da9 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -17,14 +17,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.5.9";
+  version = "4.6.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-S8/2ZLYhYKBEpz3EGTyQPAPexX4se3MnmaH5aStVEj0=";
+    hash = "sha256-/HerCiYmX1A/g1iYNk6SYFVn5dmazjdkCvkuWIak+Sw=";
   };
 
   patches = [
