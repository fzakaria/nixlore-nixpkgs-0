From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhdm: 1.87 -> 1.95
Date: Mon, 16 Nov 2026 19:44:55 +0000
Message-ID: <589143.patch.be3b3a9dd92c@nixpkgs.nixlore.dev>
In-Reply-To: <589143@nixpkgs.nixlore.dev>
References: <589143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589143/commits/be3b3a9dd92ce0649ccd9f7c089b95383f2d55ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 945bb0a9cc44..5b9bd2694f34 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhdm";
   # When updating this package, also consider updating surelog
-  version = "1.87";
+  version = "1.95";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kCCNe1elZoExc8OAtvRxwKODxCdNuVzjFQkEMntNjqI=";
+    hash = "sha256-RMoyXKsPbWR3BArOeXc2nohIhHz4/NoQxaPheX/1vvY=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
