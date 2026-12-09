From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: 8.2610.0 -> 8.2612.1
Date: Wed, 09 Dec 2026 13:43:50 +0000
Message-ID: <599833.patch.e6f6d74881ab@nixpkgs.nixlore.dev>
In-Reply-To: <599833@nixpkgs.nixlore.dev>
References: <599833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599833/commits/e6f6d74881abeb4498382f517eace71c710ede97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index a32f829377c2..b998455d5652 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -65,11 +65,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsyslog";
-  version = "8.2610.0";
+  version = "8.2612.1";
 
   src = fetchurl {
     url = "https://www.rsyslog.com/files/download/rsyslog/rsyslog-${finalAttrs.version}.tar.gz";
-    hash = "sha256-e9+V6B6mwO5dWGNC1X0qbjlbCJ+zxnMYoNxVWBbeQEs=";
+    hash = "sha256-ueWzVQQjbZroEHJ5GPFYAYoRwwXKp7OQtAL9ev9kol4=";
   };
 
   nativeBuildInputs = [
