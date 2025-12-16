From: "Sinjin2300" <root@sinjin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Run nixpkgs-fmt on package.nix
Date: Tue, 16 Dec 2025 02:21:01 +0000
Message-ID: <471222.patch.93988b232ac4@nixpkgs.nixlore.dev>
In-Reply-To: <471222@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222/commits/93988b232ac49367ba50660ccd045e92f2715ff0
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bincrypter/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
index 692faae9af87..04cac1c110d7 100644
--- a/pkgs/by-name/bi/bincrypter/package.nix
+++ b/pkgs/by-name/bi/bincrypter/package.nix
@@ -1,8 +1,8 @@
-{
-  pkgs,
-  lib,
-  fetchFromGitHub,
-  stdenv,
+{ pkgs
+, lib
+, fetchFromGitHub
+, stdenv
+,
 }:
 
 stdenv.mkDerivation {
