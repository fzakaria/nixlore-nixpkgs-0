From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anup: remove unused function arg
Date: Thu, 26 Nov 2026 14:59:23 +0000
Message-ID: <593675.patch.e427b781ec60@nixpkgs.nixlore.dev>
In-Reply-To: <593675@nixpkgs.nixlore.dev>
References: <593675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593675/commits/e427b781ec60d8bee7fd90d3a1df38f576a29b7f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/anup/package.nix b/pkgs/by-name/an/anup/package.nix
index 49969035518a..9e7c9ab4f36f 100644
--- a/pkgs/by-name/an/anup/package.nix
+++ b/pkgs/by-name/an/anup/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   sqlite,
