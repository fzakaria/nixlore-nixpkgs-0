From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2025.310.174671 -> 2025.343.178799
Date: Tue, 09 Dec 2025 08:24:46 +0000
Message-ID: <469231.patch.ebbaba2da7cb@nixpkgs.nixlore.dev>
In-Reply-To: <469231@nixpkgs.nixlore.dev>
References: <469231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469231/commits/ebbaba2da7cb3582e5510487fbe22ffd9bab078a
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 1a3ec5cbd7db..915a70f7f2df 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2025.310.174671";
+  version = "2025.342.178568";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-ZzOsXpjLBR447Kvo2kwy9y8TRm8Yp3EMlVx6vQU72jQ=";
+    hash = "sha256-FkdRlA8mZqjMNM4KgPCjvEOkRToDd2/43iGFsfciwEY=";
   };
 
   buildInputs = [
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
     description = "Twingate Client";
     homepage = "https://twingate.com";
     license = licenses.unfree;
+    maintainers = with maintainers; [ tonyshkurenko ];
     platforms = [ "x86_64-linux" ];
   };
 }
