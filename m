From: "Vinicius Bernardino" <viniciusbernardino1@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netexec: updating impacket rev
Date: Fri, 18 Jul 2025 08:28:05 +0000
Message-ID: <426317.patch.ac28d19b35a1@nixpkgs.nixlore.dev>
In-Reply-To: <426317@nixpkgs.nixlore.dev>
References: <426317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426317/commits/ac28d19b35a19b1575b082815660bf5446fe8c95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc82b506a07297821cdbfb622014a8e3821c1c23)
---
 pkgs/by-name/ne/netexec/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 0b7913cd8657..e3b5ad436a5f 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -9,12 +9,12 @@ let
     self = python;
     packageOverrides = self: super: {
       impacket = super.impacket.overridePythonAttrs {
-        version = "0.12.0.dev1-unstable-2023-11-30";
+        version = "0.12.0-unstable-2025-03-14";
         src = fetchFromGitHub {
-          owner = "Pennyw0rth";
+          owner = "fortra";
           repo = "impacket";
-          rev = "d370e6359a410063b2c9c68f6572c3b5fb178a38";
-          hash = "sha256-Jozn4lKAnLQ2I53+bx0mFY++OH5P4KyqVmrS5XJUY3E=";
+          rev = "8b4566b12fc79acb520d045dbae8f13446a9d4d7";
+          hash = "sha256-jyn5qSSAipGYhHm2EROwDHa227mnmW+d+0H0/++i1OY=";
         };
         # Fix version to be compliant with Python packaging rules
         postPatch = ''
