From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lumen-browser: format package.nix with nixpkgs-fmt
Date: Tue, 01 Sep 2026 13:04:04 +0000
Message-ID: <558790.patch.877d3bbaadca@nixpkgs.nixlore.dev>
In-Reply-To: <558790@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790/commits/877d3bbaadca6806c84665901bff933f68d54275
X-GitHub-Login: 8E1P2E8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumen-browser/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
index 8c29c95424d6..88e44cbfd95c 100644
--- a/pkgs/by-name/lu/lumen-browser/package.nix
+++ b/pkgs/by-name/lu/lumen-browser/package.nix
@@ -1,7 +1,7 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
+{ lib
+, stdenv
+, fetchFromGitHub
+,
 }:
 
 stdenv.mkDerivation {
