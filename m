From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.home-assistant-chip-wheels: don't depend on coverage
Date: Thu, 23 Oct 2025 03:17:01 +0000
Message-ID: <454759.patch.1b1fcda61c21@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/1b1fcda61c21d1c429f9136435fe9de37f84b3e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-wheels/default.nix       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index a856179eee7a..7b45a2000ec5 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -9,7 +9,6 @@
   click,
   colorama,
   coloredlogs,
-  coverage,
   cryptography,
   debugpy,
   diskcache,
@@ -217,7 +216,6 @@ stdenv.mkDerivation rec {
         build
         colorama
         coloredlogs
-        coverage
         click
         cryptography
         debugpy
