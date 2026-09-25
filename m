From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] libre-caslon: fix homepages
Date: Fri, 25 Sep 2026 22:34:09 +0000
Message-ID: <566992.patch.525cc50c781b@nixpkgs.nixlore.dev>
In-Reply-To: <566992@nixpkgs.nixlore.dev>
References: <566992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566992/commits/525cc50c781b8d2045f88d90e066317fdbda178e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-caslon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
index 18ad5a292589..fe147d234c0b 100644
--- a/pkgs/by-name/li/libre-caslon/package.nix
+++ b/pkgs/by-name/li/libre-caslon/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Caslon fonts based on hand-lettered American Caslons of 1960s";
-    homepage = "http://www.impallari.com/librecaslon";
+    homepage = [
+      "https://github.com/impallari/Libre-Caslon-Text"
+      "https://github.com/impallari/Libre-Caslon-Display/"
+    ];
     license = lib.licenses.ofl;
     maintainers = [ ];
     platforms = lib.platforms.all;
