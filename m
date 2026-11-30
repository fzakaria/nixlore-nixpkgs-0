From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readsb: 3.16.21 -> 3.16.22
Date: Mon, 30 Nov 2026 12:59:04 +0000
Message-ID: <595554.patch.cc3a454198f7@nixpkgs.nixlore.dev>
In-Reply-To: <595554@nixpkgs.nixlore.dev>
References: <595554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595554/commits/cc3a454198f7ffd0525fd71c004e188afcbbe90a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readsb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
index 1abd5f839b6f..1fd08b3db91b 100644
--- a/pkgs/by-name/re/readsb/package.nix
+++ b/pkgs/by-name/re/readsb/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "readsb";
-  version = "3.16.21";
+  version = "3.16.22";
 
   src = fetchFromGitHub {
     owner = "wiedehopf";
     repo = "readsb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oblO/tV+fUMI8VqYxsH5J56r6LxWocKTTVZTmqdqMX4=";
+    hash = "sha256-UDWCAocp9tcvX8mJkDIRDOUBNaKb0gV1+BfFsUlQWyU=";
   };
 
   strictDeps = true;
