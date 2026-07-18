From: "Dima" <uzhdimka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mitm6: fix build failure
Date: Sat, 18 Jul 2026 11:04:09 +0000
Message-ID: <543197.patch.3bf09b228355@nixpkgs.nixlore.dev>
In-Reply-To: <543197@nixpkgs.nixlore.dev>
References: <543197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543197/commits/3bf09b228355fef9e6955a8a8af342e5b0554420
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitm6/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mitm6/package.nix b/pkgs/by-name/mi/mitm6/package.nix
index 980bc703f4ab..651587d6113a 100644
--- a/pkgs/by-name/mi/mitm6/package.nix
+++ b/pkgs/by-name/mi/mitm6/package.nix
@@ -17,7 +17,6 @@ python3.pkgs.buildPythonApplication rec {
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
-    future
     netifaces
     scapy
     twisted
