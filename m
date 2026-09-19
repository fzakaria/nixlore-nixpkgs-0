From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musescore: bring fetchpatch back, as it's still used
Date: Sat, 19 Sep 2026 16:59:44 +0000
Message-ID: <564986.patch.9f367c5e1e8a@nixpkgs.nixlore.dev>
In-Reply-To: <564986@nixpkgs.nixlore.dev>
References: <564986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564986/commits/9f367c5e1e8a9f178e9aeab4fbb3e7e2aba70318
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some .nix patches and reverts just don't compose nicely.
---
 pkgs/by-name/mu/musescore/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 734aba04cfd4..655e4bc3002c 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # nativeBuildInputs
   cmake,
