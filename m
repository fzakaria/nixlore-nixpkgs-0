From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] net-snmp: update homepage to https
Date: Tue, 07 Oct 2025 04:45:05 +0000
Message-ID: <449354.patch.e5ef7183bb71@nixpkgs.nixlore.dev>
In-Reply-To: <449354@nixpkgs.nixlore.dev>
References: <449354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449354/commits/e5ef7183bb714c858d662e5da078c496f020f6d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e3e32716170ef435ac3cfbcded147712d2c8b28)
---
 pkgs/by-name/ne/net-snmp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/net-snmp/package.nix b/pkgs/by-name/ne/net-snmp/package.nix
index 1ca822f95558..888143cfcfad 100644
--- a/pkgs/by-name/ne/net-snmp/package.nix
+++ b/pkgs/by-name/ne/net-snmp/package.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Clients and server for the SNMP network monitoring protocol";
-    homepage = "http://www.net-snmp.org/";
+    homepage = "https://www.net-snmp.org/";
     license = licenses.bsd3;
     platforms = platforms.unix;
   };
