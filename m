From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpart: split doc & man outputs
Date: Fri, 23 Jan 2026 10:18:45 +0000
Message-ID: <483005.patch.91abfb82b789@nixpkgs.nixlore.dev>
In-Reply-To: <483005@nixpkgs.nixlore.dev>
References: <483005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483005/commits/91abfb82b78960712a0fee5221b99a469fc015db
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpart/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpart/package.nix b/pkgs/by-name/gp/gpart/package.nix
index c44e19fedbfb..fb41ddd671d5 100644
--- a/pkgs/by-name/gp/gpart/package.nix
+++ b/pkgs/by-name/gp/gpart/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   meta = {
     inherit (src.meta) homepage;
     description = "Guess PC-type hard disk partitions";
