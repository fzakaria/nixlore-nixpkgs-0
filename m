From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] uhd: remove unused expression arguments
Date: Tue, 20 Jan 2026 12:10:05 +0000
Message-ID: <481933.patch.7cce734cd3dc@nixpkgs.nixlore.dev>
In-Reply-To: <481933@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933/commits/7cce734cd3dc70ec1e984ef90186148264473fdc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 91fe583eaa04..e62c01e6ae98 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  substitute,
-  fetchpatch,
   fetchurl,
   fetchFromGitHub,
   cmake,
