From: "user12xxxxxx" <nauteshkanojiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tetro-tui: format package
Date: Sun, 31 May 2026 08:49:30 +0000
Message-ID: <526254.patch.ef079ebe8c01@nixpkgs.nixlore.dev>
In-Reply-To: <526254@nixpkgs.nixlore.dev>
References: <526254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526254/commits/ef079ebe8c018450a53f750ceef4e19024745bb3
X-GitHub-Login: user12xxxxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetro-tui/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
index 6817be5bf5df..db8cf7f9b064 100644
--- a/pkgs/by-name/te/tetro-tui/package.nix
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -1,4 +1,8 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
 
 rustPlatform.buildRustPackage rec {
   __structuredAttrs = true;
