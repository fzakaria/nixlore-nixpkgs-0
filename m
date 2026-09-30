From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: add fgaz to maintainers
Date: Wed, 30 Sep 2026 10:21:28 +0000
Message-ID: <568569.patch.47253900a04a@nixpkgs.nixlore.dev>
In-Reply-To: <568569@nixpkgs.nixlore.dev>
References: <568569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568569/commits/47253900a04a3ee4863f34affbabdf6904b0462b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been maintaining it for a while, let's reflect that
---
 pkgs/development/interpreters/tcl/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index a44f3ed88e9d..9e0222089ffc 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -197,7 +197,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.tcltk;
     platforms = lib.platforms.all;
     mainProgram = "tclsh";
-    maintainers = with lib.maintainers; [ agbrooks ];
+    maintainers = with lib.maintainers; [
+      agbrooks
+      fgaz
+    ];
   };
 
   passthru =
