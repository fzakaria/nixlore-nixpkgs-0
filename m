From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] open-scq30: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:13 +0000
Message-ID: <490081.patch.f6ab803f09bc@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/f6ab803f09bc4a9ae51cace946e07428ef7f7be1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-scq30/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
index 662da831b374..09a3392ab09c 100644
--- a/pkgs/by-name/op/open-scq30/package.nix
+++ b/pkgs/by-name/op/open-scq30/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-3K+/CpTGWSjCRa2vOEcDvLIiZMdntugIqnzkXF4wkng=";
 
-  INSTALL_PREFIX = placeholder "out";
+  env.INSTALL_PREFIX = placeholder "out";
 
   # Requires headphones
   doCheck = false;
