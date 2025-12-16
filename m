From: "Sinjin2300" <root@sinjin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Used treefmt instead...
Date: Tue, 16 Dec 2025 02:21:02 +0000
Message-ID: <471222.patch.fbc6364f2786@nixpkgs.nixlore.dev>
In-Reply-To: <471222@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222/commits/fbc6364f2786e4cb60f4137499b7294d6fe6ada8
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bincrypter/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
index 04cac1c110d7..692faae9af87 100644
--- a/pkgs/by-name/bi/bincrypter/package.nix
+++ b/pkgs/by-name/bi/bincrypter/package.nix
@@ -1,8 +1,8 @@
-{ pkgs
-, lib
-, fetchFromGitHub
-, stdenv
-,
+{
+  pkgs,
+  lib,
+  fetchFromGitHub,
+  stdenv,
 }:
 
 stdenv.mkDerivation {
