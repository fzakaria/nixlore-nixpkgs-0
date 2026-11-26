From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vamp-plugin-sdk: use tag
Date: Thu, 26 Nov 2026 17:17:31 +0000
Message-ID: <593725.patch.c85f09b9363c@nixpkgs.nixlore.dev>
In-Reply-To: <593725@nixpkgs.nixlore.dev>
References: <593725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593725/commits/c85f09b9363ccd9f11633747dbf747d2ba3fd464
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vamp-plugin-sdk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vamp-plugin-sdk/package.nix b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
index 3c12100c4b88..382fe6edc893 100644
--- a/pkgs/by-name/va/vamp-plugin-sdk/package.nix
+++ b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "vamp-plugins";
     repo = "vamp-plugin-sdk";
-    rev = "vamp-plugin-sdk-v${finalAttrs.version}";
+    tag = "vamp-plugin-sdk-v${finalAttrs.version}";
     hash = "sha256-5jNA6WmeIOVjkEMZXB5ijxyfJT88alVndBif6dnUFdI=";
   };
 
