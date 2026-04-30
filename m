From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lwd: 0.4 -> 0.5
Date: Thu, 30 Apr 2026 19:46:54 +0000
Message-ID: <515147.patch.f2f8080c7116@nixpkgs.nixlore.dev>
In-Reply-To: <515147@nixpkgs.nixlore.dev>
References: <515147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515147/commits/f2f8080c71163d7139a511380403ae0230153afb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwd/default.nix b/pkgs/development/ocaml-modules/lwd/default.nix
index 771b003b50a2..58e170a46902 100644
--- a/pkgs/development/ocaml-modules/lwd/default.nix
+++ b/pkgs/development/ocaml-modules/lwd/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage rec {
   pname = "lwd";
-  version = "0.4";
+  version = "0.5";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/let-def/lwd/releases/download/v${version}/lwd-${version}.tbz";
-    hash = "sha256-nnFltlBWfPOerF4HuVNGzXcZxRSdsM+abeD5ZdQ+x8U=";
+    hash = "sha256-YAZjeLuhAxUCB3RrBul4u70g5TEqT2C7Z09YbYyPZOY=";
   };
 
   propagatedBuildInputs = [ seq ];
