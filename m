From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsilence: add missing dependency pkg-resources-backport
Date: Sat, 07 Nov 2026 17:47:21 +0000
Message-ID: <584606.patch.4e3e22f36f16@nixpkgs.nixlore.dev>
In-Reply-To: <584606@nixpkgs.nixlore.dev>
References: <584606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584606/commits/4e3e22f36f16f3a36639cb7c32e4fc9552dee3d3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsilence/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unsilence/package.nix b/pkgs/by-name/un/unsilence/package.nix
index 409ee04fb12a..d38af8990079 100644
--- a/pkgs/by-name/un/unsilence/package.nix
+++ b/pkgs/by-name/un/unsilence/package.nix
@@ -21,6 +21,7 @@ python3Packages.buildPythonPackage rec {
   ];
 
   dependencies = with python3Packages; [
+    pkg-resources-backport
     rich
   ];
 
