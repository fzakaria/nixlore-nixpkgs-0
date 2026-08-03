From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jicofo: 1.0-1153 -> 1.0-1183
Date: Mon, 03 Aug 2026 02:56:56 +0000
Message-ID: <548656.patch.365feef4f746@nixpkgs.nixlore.dev>
In-Reply-To: <548656@nixpkgs.nixlore.dev>
References: <548656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548656/commits/365feef4f746819ac2ba117f51aa65196f23afe0
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jicofo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jicofo/package.nix b/pkgs/by-name/ji/jicofo/package.nix
index 5ccd3a39cf34..0e37ae0b46c5 100644
--- a/pkgs/by-name/ji/jicofo/package.nix
+++ b/pkgs/by-name/ji/jicofo/package.nix
@@ -9,10 +9,10 @@
 
 let
   pname = "jicofo";
-  version = "1.0-1153";
+  version = "1.0-1183";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jicofo_${version}-1_all.deb";
-    sha256 = "tBvaXyRqNg8VeIy3aI1HbrZNlelsYowLOVlsXyap+gA=";
+    sha256 = "72MSkZYShvKwGtOWr21cd6W17WjootOcC6aA+QPIdOk=";
   };
 in
 stdenv.mkDerivation {
