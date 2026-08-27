From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xearth: mark as `unfreeRedistributable`
Date: Thu, 27 Aug 2026 17:33:01 +0000
Message-ID: <557112.patch.afbadc1bd414@nixpkgs.nixlore.dev>
In-Reply-To: <557112@nixpkgs.nixlore.dev>
References: <557112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557112/commits/afbadc1bd4143bf7dd56a68274a101ca1d5e1255
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can only be used for non-commercial and not-for-profit purposes,
see https://xearth.org/copyright.html.
---
 pkgs/by-name/xe/xearth/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index 49d17d289cdb..4efc5a2f9f04 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -50,11 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
       By default, xearth updates the displayed image every  five  minutes.
     '';
     maintainers = with lib.maintainers; [ mafo ];
-    license = {
-      fullName = "xearth license";
-      url = "https://xearth.org/copyright.html";
-      free = true;
-    };
+    # https://xearth.org/copyright.html
+    # > for non-commercial and not-for-profit purposes
+    license = lib.licenses.unfreeRedistributable;
     platforms = lib.platforms.unix;
   };
 })
