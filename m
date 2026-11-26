From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bandwhich: remove unused function arg
Date: Thu, 26 Nov 2026 15:15:37 +0000
Message-ID: <593681.patch.c20569681a26@nixpkgs.nixlore.dev>
In-Reply-To: <593681@nixpkgs.nixlore.dev>
References: <593681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593681/commits/c20569681a267f4ad7af988213feb950251e0636
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandwhich/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ba/bandwhich/package.nix b/pkgs/by-name/ba/bandwhich/package.nix
index 5cfe52a337da..babc8e4f7555 100644
--- a/pkgs/by-name/ba/bandwhich/package.nix
+++ b/pkgs/by-name/ba/bandwhich/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
