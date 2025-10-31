From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: 1.0-unstable-2025-10-27 -> 1.0-unstable-2025-10-30
Date: Fri, 31 Oct 2025 18:12:06 +0000
Message-ID: <457317.patch.06ef7e2585aa@nixpkgs.nixlore.dev>
In-Reply-To: <457317@nixpkgs.nixlore.dev>
References: <457317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457317/commits/06ef7e2585aa3808f05eb9b794168cf6b7a76236
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index fcfe24412e90..987d7c0b9f53 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "1.0-unstable-2025-10-27";
+  version = "1.0-unstable-2025-10-30";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "1588f0b69b024523b48ad0276d4792b8eafbcc40";
-    hash = "sha256-ytrgqLUrOFfac44KUTnxputPU7OjcpCpHKLNqBnXlOY=";
+    rev = "8a1ef8e30d6c1c2f2b0c9151b74e427dcf112a7a";
+    hash = "sha256-yf5xSXxWeIBDJ1UHJSY2grAQr6by/KU6Lj61nFR9E9Y=";
   };
 
   patches = [ ./fix-build-qt-6.10.patch ];
