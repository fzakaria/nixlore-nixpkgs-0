From: "seike" <seike@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rpki-client: make description more streamlined
Date: Sun, 28 Sep 2025 14:15:28 +0000
Message-ID: <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
In-Reply-To: <446920@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920/commits/9d92fd53206c45fc63a561fe7b47164126ebc58d
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpki-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
index 2a7bcfe23158..533f8c8fe710 100644
--- a/pkgs/by-name/rp/rpki-client/package.nix
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "rpki-client is a FREE, easy-to-use implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";
+    description = "Implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";
     license = lib.licenses.isc;
     homepage = "https://rpki-client.org";
     maintainers = with lib.maintainers; [ seike ];
