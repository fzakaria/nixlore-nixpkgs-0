From: =?utf-8?q?Aleix_Bon=C3=A9?= <aleix.boneribo@bsc.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpich: add meta.changelog
Date: Sun, 02 Nov 2025 18:54:17 +0000
Message-ID: <457877.patch.d9ec653ac57c@nixpkgs.nixlore.dev>
In-Reply-To: <457877@nixpkgs.nixlore.dev>
References: <457877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457877/commits/d9ec653ac57cefb7f8175daab8ac9e90a64ce3c4
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 494f3a686e7f..bc33094001e2 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -118,6 +118,7 @@ stdenv.mkDerivation rec {
       version 2.
     '';
     homepage = "https://www.mpich.org";
+    changelog = "https://github.com/pmodels/mpich/releases/tag/v${version}";
     license = {
       url = "https://github.com/pmodels/mpich/blob/15f59ab2b740539472dfd130f7fe01b61c28bba4/COPYRIGHT";
       fullName = "MPICH license (permissive)";
