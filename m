From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizinc-ide: 2.9.5 -> 2.9.7
Date: Fri, 24 Apr 2026 12:52:59 +0000
Message-ID: <513071.patch.4f3c3a4f0857@nixpkgs.nixlore.dev>
In-Reply-To: <513071@nixpkgs.nixlore.dev>
References: <513071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513071/commits/4f3c3a4f085720de9f99d33acf7bf9cdd62ab15c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizinc-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc-ide/package.nix b/pkgs/by-name/mi/minizinc-ide/package.nix
index 760fab209312..16ebce5c675b 100644
--- a/pkgs/by-name/mi/minizinc-ide/package.nix
+++ b/pkgs/by-name/mi/minizinc-ide/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc-ide";
-  version = "2.9.5";
+  version = "2.9.7";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
     rev = finalAttrs.version;
-    hash = "sha256-VqVcByPBS7UBU/h5NIUltIKA0POAX1dUVgMsn5b9C4w=";
+    hash = "sha256-uOWV+mMIczszFg4BuLADRKoOeTQEYecwMKFwH6v6zl8=";
     fetchSubmodules = true;
   };
 
