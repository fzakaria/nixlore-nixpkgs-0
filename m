From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] typstPackages.*: set meta.generated = true
Date: Fri, 05 Jun 2026 08:28:03 +0000
Message-ID: <528290.patch.9f29d9cc2c97@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290/commits/9f29d9cc2c976b5e030de505e1d9648e9dd13b09
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ty/typst/build-universe-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typst/build-universe-package.nix b/pkgs/by-name/ty/typst/build-universe-package.nix
index a7628f6412dd..88556ec1b044 100644
--- a/pkgs/by-name/ty/typst/build-universe-package.nix
+++ b/pkgs/by-name/ty/typst/build-universe-package.nix
@@ -45,6 +45,7 @@ lib.extendMkDerivation {
           RossSmyth
         ];
         license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) license;
+        generated = true;
       }
       // lib.optionalAttrs (homepage != null) { inherit homepage; };
     };
