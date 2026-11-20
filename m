From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] angie-console-light: 1.8.2 -> 1.9.1
Date: Fri, 20 Nov 2026 08:32:44 +0000
Message-ID: <590767.patch.827c3936343f@nixpkgs.nixlore.dev>
In-Reply-To: <590767@nixpkgs.nixlore.dev>
References: <590767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590767/commits/827c3936343fd78a4eda488630389aa36bd39f77
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angie-console-light/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angie-console-light/package.nix b/pkgs/by-name/an/angie-console-light/package.nix
index 9f65a6e57ae4..d5fb8c618b08 100644
--- a/pkgs/by-name/an/angie-console-light/package.nix
+++ b/pkgs/by-name/an/angie-console-light/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.8.2";
+  version = "1.9.1";
   pname = "angie-console-light";
 
   src = fetchurl {
     url = "https://download.angie.software/files/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-q27UPgWvOoEXa8Ih3sEFuoO7u5gvLtpoe7ZJYMmZtRc=";
+    hash = "sha256-HjY9s8NVqVQvWAVeI/OX4udrZz67PgctOy4BD9oVWLE=";
   };
 
   outputs = [
