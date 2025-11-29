From: "Wojciech Nawrocki" <wjnawrocki+gh@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: formatting
Date: Sat, 29 Nov 2025 22:25:06 +0000
Message-ID: <466405.patch.1bd3700167d9@nixpkgs.nixlore.dev>
In-Reply-To: <466405@nixpkgs.nixlore.dev>
References: <466405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466405/commits/1bd3700167d93ae6120ad35347f0cf9d850b78ed
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index 41a5d1da5ca2..0582baf86b7f 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  nix-update-script
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
