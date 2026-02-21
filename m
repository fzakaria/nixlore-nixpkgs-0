From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/52] aeolus: hardcode subdir path
Date: Sat, 21 Feb 2026 14:28:05 +0000
Message-ID: <492790.patch.88d4cdcb4961@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/88d4cdcb4961bf62e8a71d6ba81bee0c54c41855
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeolus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index e62a65cbbe38..6242734f9045 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       cfg = ''
         # Aeolus system wide default options
         # Ignored if ~/.aeolusrc with local options exists
-        -u -S ${aeolus-stops}/${aeolus-stops.subdir}
+        -u -S ${aeolus-stops}/share/Aeolus/stops
       '';
     in
     ''
