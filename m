From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: 0.4.9.1 -> 0.4.9.3
Date: Tue, 25 Aug 2026 14:12:02 +0000
Message-ID: <556414.patch.93e2b4c510c6@nixpkgs.nixlore.dev>
In-Reply-To: <556414@nixpkgs.nixlore.dev>
References: <556414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556414/commits/93e2b4c510c6c48c64105a2c840b4e5b9b88ef31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanopb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanopb/package.nix b/pkgs/by-name/na/nanopb/package.nix
index 3aa117b922c8..67f8dddb4cb3 100644
--- a/pkgs/by-name/na/nanopb/package.nix
+++ b/pkgs/by-name/na/nanopb/package.nix
@@ -61,13 +61,13 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "nanopb";
-    version = "0.4.9.1";
+    version = "0.4.9.3";
 
     src = fetchFromGitHub {
       owner = "nanopb";
       repo = "nanopb";
       rev = self.version;
-      hash = "sha256-bMSZZaF8egAegi3enCM+DRyxOrPoWKAKybvWsrKZEDc=";
+      hash = "sha256-4f1aX6czadKxVpPvraXtACoBwAA3y29EX120h3qAnSE=";
     };
 
     dontPatch = true;
