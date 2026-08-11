From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofer: 1.4.13 -> 1.5.0
Date: Tue, 11 Aug 2026 13:03:36 +0000
Message-ID: <551484.patch.1574640f7525@nixpkgs.nixlore.dev>
In-Reply-To: <551484@nixpkgs.nixlore.dev>
References: <551484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551484/commits/1574640f75251c9a3a9851b86cbf74445a1b43d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spoofer/package.nix b/pkgs/by-name/sp/spoofer/package.nix
index c4d5f26a4d9f..1cdbbdcc1da3 100644
--- a/pkgs/by-name/sp/spoofer/package.nix
+++ b/pkgs/by-name/sp/spoofer/package.nix
@@ -17,11 +17,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spoofer";
-  version = "1.4.13";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://www.caida.org/projects/spoofer/downloads/spoofer-${finalAttrs.version}.tar.gz";
-    hash = "sha256-n3B2yAckbcm2kyv5QzBGh4nvKa0S/+EbGCxe0eyWG1U=";
+    hash = "sha256-uWQcfKAs8Ho8Zh+67exRVJOyM9i+sgu/7t8vuVWGyIU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
