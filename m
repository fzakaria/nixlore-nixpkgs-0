From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sofia_sip: Adopt by NGI team
Date: Thu, 09 Oct 2025 14:08:48 +0000
Message-ID: <450301.patch.e861184584c2@nixpkgs.nixlore.dev>
In-Reply-To: <450301@nixpkgs.nixlore.dev>
References: <450301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450301/commits/e861184584c23d274a2b410c04ce641041ec71eb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BigBlueButton uses this, and it is currently unmaintained.
---
 pkgs/by-name/so/sofia_sip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sofia_sip/package.nix b/pkgs/by-name/so/sofia_sip/package.nix
index 07cea5843029..3b9229c8af57 100644
--- a/pkgs/by-name/so/sofia_sip/package.nix
+++ b/pkgs/by-name/so/sofia_sip/package.nix
@@ -90,5 +90,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/freeswitch/sofia-sip";
     platforms = platforms.unix;
     license = licenses.lgpl2;
+    teams = [ lib.teams.ngi ];
   };
 }
