From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-05-23 -> 2026.1.0-unstable-2026-06-08
Date: Tue, 02 Jun 2026 21:39:07 +0000
Message-ID: <527304.patch.e1705e9bc072@nixpkgs.nixlore.dev>
In-Reply-To: <527304@nixpkgs.nixlore.dev>
References: <527304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527304/commits/e1705e9bc072a59deac22740ca7c77bf606cba7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index d3198e72627e..806e08afb4d3 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-05-23";
+  version = "2026.1.0-unstable-2026-06-08";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "5c4b8f13617b69e4c315a86c0adafdccc01223cd";
-    hash = "sha256-ppUtkudwXAaFipKY554ZgLF/Nqi+hLMy8BMhNc8q8UQ=";
+    rev = "2a6f10fec50940125d2409b151cf05eeb58cebfe";
+    hash = "sha256-p3Sy/JVa8LFNyF/SUVLrUsPebaOMZe0cSC8Lo6R/kMQ=";
   };
 
   aruco = callPackage ./aruco.nix { };
