From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serviio: 2.4 -> 2.5
Date: Fri, 22 May 2026 01:33:45 +0000
Message-ID: <522878.patch.1639a5fa5781@nixpkgs.nixlore.dev>
In-Reply-To: <522878@nixpkgs.nixlore.dev>
References: <522878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522878/commits/1639a5fa5781fd917cd4037a296ac9f64ec1e0a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serviio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/serviio/package.nix b/pkgs/by-name/se/serviio/package.nix
index 5cf037176f85..96d9f07860d2 100644
--- a/pkgs/by-name/se/serviio/package.nix
+++ b/pkgs/by-name/se/serviio/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "serviio";
-  version = "2.4";
+  version = "2.5";
 
   src = fetchurl {
     url = "https://download.serviio.org/releases/${pname}-${version}-linux.tar.gz";
-    sha256 = "sha256-ssi2fKbAMizr5eLAMng+G25ui3v98zCNWzMg7uLgGas=";
+    sha256 = "sha256-FIUtjdhpWSQbOrS9JySgA6DJqNJv6FRWOQ9gsJYAzN0=";
   };
 
   installPhase = ''
