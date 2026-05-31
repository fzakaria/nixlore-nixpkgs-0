From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] epifaster: set __structuredAttrs = true
Date: Sun, 31 May 2026 19:17:44 +0000
Message-ID: <526465.patch.779d7973306c@nixpkgs.nixlore.dev>
In-Reply-To: <526465@nixpkgs.nixlore.dev>
References: <526465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526465/commits/779d7973306c8ae479d7c490fd66af7772eaf49d
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epifaster/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epifaster/package.nix b/pkgs/by-name/ep/epifaster/package.nix
index 1afd46f44d5d..7008f2b48b54 100644
--- a/pkgs/by-name/ep/epifaster/package.nix
+++ b/pkgs/by-name/ep/epifaster/package.nix
@@ -1,9 +1,11 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
+  __structuredAttrs = true;
   pname = "epifaster";
   version = "1.0";
 
