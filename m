From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: fix license for enterprise flavour
Date: Sat, 03 Oct 2026 14:30:40 +0000
Message-ID: <569855.patch.1e2cbf679727@nixpkgs.nixlore.dev>
In-Reply-To: <569855@nixpkgs.nixlore.dev>
References: <569855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569855/commits/1e2cbf679727d8ff35c07c1f724e5878e00044e2
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a typo in license definition for the unfree enterprise flavour of
grist
---
 pkgs/by-name/gr/grist-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index 7e9a65d200fc..5fb8c4553100 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -237,7 +237,7 @@ stdenv.mkDerivation (
         spreadsheets.
       '';
       homepage = "https://github.com/gristlabs/grist-core";
-      license = if enterpriseEdition then lib.unfree else lib.licenses.asl20;
+      license = if enterpriseEdition then lib.licenses.unfree else lib.licenses.asl20;
       platforms = lib.platforms.linux;
     };
   }
