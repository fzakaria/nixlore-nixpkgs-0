From: "Hugh Mandalidis" <mandalidis.hugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] adriconf: remove unused pcre dependency
Date: Thu, 19 Feb 2026 22:53:38 +0000
Message-ID: <492288.patch.7ddb319f6e8a@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/7ddb319f6e8a3ba126f39f8541edf7192c06cb6f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adriconf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index 9577c178a2b9..008014731f02 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -9,7 +9,6 @@
   libdrm,
   libGL,
   atkmm,
-  pcre,
   gtkmm4,
   pugixml,
   libgbm,
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
     libdrm
     libGL
     atkmm
-    pcre
     gtkmm4
     pugixml
     libgbm
