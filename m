From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] octoprint.python.pkgs.OctoPrint-PrintTimeGenius: 2.3.3-> 2.4.0
Date: Tue, 23 Sep 2025 04:08:27 +0000
Message-ID: <445404.patch.8e84e5f6ae14@nixpkgs.nixlore.dev>
In-Reply-To: <445404@nixpkgs.nixlore.dev>
References: <445404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445404/commits/8e84e5f6ae14b2ec73c60e73fdf0345537aae856
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28ba8c5d4da10bec42bc5c9690965b2988352ace)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index d79cc5bb70e7..0296148f6512 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -366,13 +366,13 @@ in
 
   printtimegenius = buildPlugin rec {
     pname = "printtimegenius";
-    version = "2.3.3";
+    version = "2.4.0";
 
     src = fetchFromGitHub {
       owner = "eyal0";
       repo = "OctoPrint-PrintTimeGenius";
       rev = version;
-      sha256 = "sha256-hqm8RShCNpsVbrVXquat5VXqcVc7q5tn5+7Ipqmaw4U=";
+      sha256 = "sha256-+EmM61s8HHcTIf0xoHkxEP7eqaNYB6ls61YwSXiVzyA=";
     };
 
     propagatedBuildInputs = with super; [
