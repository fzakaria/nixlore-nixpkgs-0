From: "Marvin Ludwig" <kontakt@marvinludwig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: add pyasn1 to propagatedBuildInputs to fix kirbi2john.py runtime error
Date: Sun, 28 Sep 2025 07:58:24 +0000
Message-ID: <446849.patch.d61d60b6f157@nixpkgs.nixlore.dev>
In-Reply-To: <446849@nixpkgs.nixlore.dev>
References: <446849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446849/commits/d61d60b6f1577ba99e137965716e836add629320
X-GitHub-Login: Marv963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index e4953f51ffad..304c31ad4e9a 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation {
       dpkt
       scapy
       lxml
+      pyasn1
     ])
     ++ (with perlPackages; [
       # For pass_gen.pl
