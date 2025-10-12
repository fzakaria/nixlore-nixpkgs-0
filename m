From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {spandsp,spandsp3}: Adopt by NGI team
Date: Sun, 12 Oct 2025 21:09:46 +0000
Message-ID: <451464.patch.f9cc041eded0@nixpkgs.nixlore.dev>
In-Reply-To: <451464@nixpkgs.nixlore.dev>
References: <451464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451464/commits/f9cc041eded01c0abea01eafd5852d1fa230ecb2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BigBlueButton uses this.
---
 pkgs/development/libraries/spandsp/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 6b31524cdecb..baff42276a60 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -204,6 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/freeswitch/spandsp";
     platforms = with lib.platforms; unix;
     maintainers = with lib.maintainers; [ misuzu ];
+    teams = [ lib.teams.ngi ];
     license = lib.licenses.gpl2;
     downloadPage = "http://www.soft-switch.org/downloads/spandsp/";
   };
