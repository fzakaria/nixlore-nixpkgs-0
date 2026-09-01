From: "Roman Maksimovich" <r.a.maksimovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshash: 0.1.16.0 -> 0.1.20.2
Date: Tue, 01 Sep 2026 09:08:32 +0000
Message-ID: <558728.patch.32d69257d4df@nixpkgs.nixlore.dev>
In-Reply-To: <558728@nixpkgs.nixlore.dev>
References: <558728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558728/commits/32d69257d4dfca43faac512bfe84179d59f23b52
X-GitHub-Login: thornoar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index 8f7579fe23d1..5055f26c7ea1 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -5,12 +5,12 @@
 }:
 haskellPackages.mkDerivation rec {
   pname = "pshash";
-  version = "0.1.16.0";
+  version = "0.1.20.2";
   src = fetchFromGitHub {
     owner = "thornoar";
     repo = "pshash";
     tag = "v${version}";
-    hash = "sha256-3Qe52Hto3Z96b5q9TLz7XB7BzMfdNBd4p8V6dknH6VM=";
+    hash = "sha256-MQPOvVGWD2PeMf84asYlM5toEKJjOzGDrHKyqJTeSgg=";
   };
 
   postPatch = ''
@@ -31,6 +31,7 @@ haskellPackages.mkDerivation rec {
     base
     containers
     directory
+    random
   ];
 
   license = lib.licenses.mit;
