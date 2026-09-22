From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: add cube to the binaries
Date: Tue, 22 Sep 2026 15:21:57 +0000
Message-ID: <565890.patch.ae4203822a27@nixpkgs.nixlore.dev>
In-Reply-To: <565890@nixpkgs.nixlore.dev>
References: <565890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565890/commits/ae4203822a27c039c4f7a711d178697c1c111850
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index d68c59122fd0..89320c6f8176 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     runHook postConfigure
   '';
 
-  userExec = "astro class greg mapping sic";
+  userExec = "astro class cube greg mapping sic";
 
   postInstall = ''
     mkdir -p $out/bin
