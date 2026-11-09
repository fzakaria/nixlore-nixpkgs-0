From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-10-30 -> 0-unstable-2026-11-06
Date: Mon, 09 Nov 2026 10:20:07 +0000
Message-ID: <585366.patch.f64d06f07377@nixpkgs.nixlore.dev>
In-Reply-To: <585366@nixpkgs.nixlore.dev>
References: <585366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585366/commits/f64d06f07377afa0369f10ac76a4769a18740e02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 9354c3a22088..9d5805b76b4c 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,13 +64,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "11fe9d529a18ff4f23c440939f53593eb74212b1";
-    hash = "sha256-REOmcSQ5RpeBpkwk6Z4Rgul6OMELf4+bpAhZGSwr4w4=";
+    rev = "3ce1ec6716455897d9f064a279129ca3337af01f";
+    hash = "sha256-8IuypI9F++8TU+UPl+9NiGLvUe62tXLta/bOmkuPA6g=";
     fetchSubmodules = true;
   };
 
