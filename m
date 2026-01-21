From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inih: add dev output
Date: Wed, 21 Jan 2026 11:20:15 +0000
Message-ID: <482249.patch.ac24eba7a487@nixpkgs.nixlore.dev>
In-Reply-To: <482249@nixpkgs.nixlore.dev>
References: <482249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482249/commits/ac24eba7a487ddcb09e7ac233136ea117693dd46
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inih/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/in/inih/package.nix b/pkgs/by-name/in/inih/package.nix
index 4bfe3df86292..f1e4c50c8b7b 100644
--- a/pkgs/by-name/in/inih/package.nix
+++ b/pkgs/by-name/in/inih/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     description = "Simple .INI file parser in C, good for embedded systems";
     homepage = "https://github.com/benhoyt/inih";
