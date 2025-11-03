From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.iClick: fix build
Date: Mon, 03 Nov 2025 21:08:50 +0000
Message-ID: <458242.patch.a27b7c2e8a56@nixpkgs.nixlore.dev>
In-Reply-To: <458242@nixpkgs.nixlore.dev>
References: <458242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458242/commits/a27b7c2e8a56b9bdc1b8c7dd26dcc8e3a1f11c60
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..29d6799830b7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1531,6 +1531,7 @@ let
     "gWidgets2tcltk"
     "HiveR"
     "ic50"
+    "iClick"
     "iDynoR"
     "iplots"
     "likeLTD"
