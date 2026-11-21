From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartdns: 48.4 -> 48.5
Date: Sat, 21 Nov 2026 00:48:51 +0000
Message-ID: <591103.patch.95d74a462549@nixpkgs.nixlore.dev>
In-Reply-To: <591103@nixpkgs.nixlore.dev>
References: <591103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591103/commits/95d74a46254934b4552327abc9bc2d657c744acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartdns/package.nix b/pkgs/by-name/sm/smartdns/package.nix
index a39a6721ce9e..55d5135e944f 100644
--- a/pkgs/by-name/sm/smartdns/package.nix
+++ b/pkgs/by-name/sm/smartdns/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartdns";
-  version = "48.4";
+  version = "48.5";
 
   src = fetchFromGitHub {
     owner = "pymumu";
     repo = "smartdns";
     rev = "Release${finalAttrs.version}";
-    hash = "sha256-q9xHDccu2WUwQl9nCbxdtNFLpq5ei7V8XIoRa7w5BpE=";
+    hash = "sha256-NYy7cfZ2FntVlpcDX4xGJFf4zY4Ns0ol1WIWIAEQeSc=";
   };
 
   buildInputs = [ openssl ];
