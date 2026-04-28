From: "Ryan Cao" <hello@ryanccn.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: keep hinted fonts in output
Date: Tue, 28 Apr 2026 22:46:56 +0000
Message-ID: <514577.patch.d438068c8974@nixpkgs.nixlore.dev>
In-Reply-To: <514577@nixpkgs.nixlore.dev>
References: <514577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514577/commits/d438068c8974d6dc3c624999136330cdbdbb46ff
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index aa16c8884815..56b6d2a6510c 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
       }
     ) selectedFamilies;
     postBuild = ''
-      find "$out" \( -name hinted -or -name unhinted -or -name split \) -exec rm -fr {} +
+      find "$out" \( -name unhinted -or -name split \) -exec rm -fr {} +
     '';
   };
 
