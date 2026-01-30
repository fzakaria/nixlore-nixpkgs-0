From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnav: split man output
Date: Fri, 30 Jan 2026 13:09:44 +0000
Message-ID: <485316.patch.df57a97f9b16@nixpkgs.nixlore.dev>
In-Reply-To: <485316@nixpkgs.nixlore.dev>
References: <485316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485316/commits/df57a97f9b16d354ec2b9e0b678f96ecbdaed8cf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnav/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index d69ed07aaa3e..b59d8ea3c0ae 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -82,6 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
     extraArgs = [ "--version-regex=^v(\\d+(?:\\.\\d+)*)$" ];
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     homepage = "https://github.com/tstack/lnav";
     description = "Logfile Navigator";
