From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tclPackages.tclreadline: use tclRequiresCheck
Date: Mon, 16 Mar 2026 17:22:48 +0000
Message-ID: <500462.patch.469a917cd601@nixpkgs.nixlore.dev>
In-Reply-To: <500462@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462/commits/469a917cd6013440170ea8d9d6565f31f92f30b7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
index 6ba554caacf8..56e061838e97 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
@@ -58,6 +58,8 @@ mkTclDerivation rec {
     done
   '';
 
+  tclRequiresCheck = [ "tclreadline" ];
+
   meta = {
     description = "GNU readline for interactive tcl shells";
     homepage = "https://github.com/flightaware/tclreadline";
