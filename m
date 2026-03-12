From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spandsp: fix dead source URL, add mirror
Date: Thu, 12 Mar 2026 04:47:38 +0000
Message-ID: <499147.patch.10a4220c8ac2@nixpkgs.nixlore.dev>
In-Reply-To: <499147@nixpkgs.nixlore.dev>
References: <499147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499147/commits/10a4220c8ac24529241c891f2190edc0b69946e2
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spandsp/common.nix  | 2 +-
 pkgs/development/libraries/spandsp/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 1aacb0f1123f..3c320cedd9dd 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -220,6 +220,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ misuzu ];
     teams = [ lib.teams.ngi ];
     license = lib.licenses.gpl2;
-    downloadPage = "http://www.soft-switch.org/downloads/spandsp/";
+    downloadPage = "https://github.com/freeswitch/spandsp";
   };
 })
diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
index 0a06b112e4c2..df1b5639bc47 100644
--- a/pkgs/development/libraries/spandsp/default.nix
+++ b/pkgs/development/libraries/spandsp/default.nix
@@ -7,7 +7,7 @@
 (callPackage ./common.nix { }) rec {
   version = "0.0.6";
   src = fetchurl {
-    url = "https://www.soft-switch.org/downloads/spandsp/spandsp-${version}.tar.gz";
+    url = "https://src.fedoraproject.org/lookaside/pkgs/spandsp/spandsp-${version}.tar.gz/897d839516a6d4edb20397d4757a7ca3/spandsp-${version}.tar.gz";
     sha256 = "0rclrkyspzk575v8fslzjpgp4y2s4x7xk3r55ycvpi4agv33l1fc";
   };
   patches = [
