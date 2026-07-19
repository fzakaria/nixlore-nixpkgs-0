From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] aeroflare: format package.nix
Date: Sun, 19 Jul 2026 18:01:35 +0000
Message-ID: <543567.patch.4547a515bacb@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/4547a515bacbbad68f79dc65af19850aa3039649
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeroflare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index be4cb66e1a72..896569d4cfca 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     ${finalAttrs.finalPackage}/bin/aeroflare version \
       | grep "^aeroflare version ${finalAttrs.version}$"
     touch "$out"
-    '';
+  '';
 
   meta = with lib; {
     description = "The OCI-based Nix-Binary-Cache written in Go";
